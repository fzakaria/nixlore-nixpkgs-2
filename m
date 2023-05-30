From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcov: 1.16 -> 2.1
Date: Tue, 30 May 2023 09:39:02 +0000
Message-ID: <234724.c1568119779@nixpkgs.nixlore.dev>
In-Reply-To: <234724@nixpkgs.nixlore.dev>
References: <234724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234724#issuecomment-1568119779
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
$ /nix/store/bynvfdd69r7qpbk2lik41dmp9kjc14qr-lcov-2.0/bin/lcov
Can't locate Capture/Tiny.pm in @INC (you may need to install the Capture::Tiny module) (@INC contains: /nix/store/bynvfdd69r7qpbk2lik41dmp9kjc14qr-lcov-2.0/lib/lcov /nix/store/cazhms5qwdc5inmbxdzkhd2bb95qg70w-perl5.36.0-PerlIO-gzip-0.20/lib/perl5/site_perl/5.36.0/x86_64-linux-thread-multi /nix/store/cazhms5qwdc5inmbxdzkhd2bb95qg70w-perl5.36.0-PerlIO-gzip-0.20/lib/perl5/site_perl/5.36.0 /nix/store/cazhms5qwdc5inmbxdzkhd2bb95qg70w-perl5.36.0-PerlIO-gzip-0.20/lib/perl5/site_perl /nix/store/afinw8cwy7r0hy9dfphif39n7hq7pdb8-perl5.36.0-JSON-4.02/lib/perl5/site_perl/5.36.0/x86_64-linux-thread-multi /nix/store/afinw8cwy7r0hy9dfphif39n7hq7pdb8-perl5.36.0-JSON-4.02/lib/perl5/site_perl/5.36.0 /nix/store/afinw8cwy7r0hy9dfphif39n7hq7pdb8-perl5.36.0-JSON-4.02/lib/perl5/site_perl /nix/store/5qg40449fx96jl4sq0mbgifdppxq4zap-perl-5.36.0/lib/perl5/site_perl/5.36.0/x86_64-linux-thread-multi /nix/store/5qg40449fx96jl4sq0mbgifdppxq4zap-perl-5.36.0/lib/perl5/site_perl/5.36.0 /nix/store/5qg40449fx96jl4sq0mbgifdppxq4zap-perl-5.36.0/lib/perl5/5.36.0/x86_64-linux-thread-multi /nix/store/5qg40449fx96jl4sq0mbgifdppxq4zap-perl-5.36.0/lib/perl5/5.36.0) at /nix/store/bynvfdd69r7qpbk2lik41dmp9kjc14qr-lcov-2.0/lib/lcov/lcovutil.pm line 14.
BEGIN failed--compilation aborted at /nix/store/bynvfdd69r7qpbk2lik41dmp9kjc14qr-lcov-2.0/lib/lcov/lcovutil.pm line 14.
Compilation failed in require at /nix/store/bynvfdd69r7qpbk2lik41dmp9kjc14qr-lcov-2.0/bin/.lcov-wrapped line 102.
BEGIN failed--compilation aborted at /nix/store/bynvfdd69r7qpbk2lik41dmp9kjc14qr-lcov-2.0/bin/.lcov-wrapped line 102.
```
