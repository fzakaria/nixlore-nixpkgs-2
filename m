From: "zoranbosnjak" <zoranbosnjak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to build behind SSL proxy
Date: Tue, 15 Nov 2022 15:40:57 +0000
Message-ID: <201189.c1315493985@nixpkgs.nixlore.dev>
In-Reply-To: <201189@nixpkgs.nixlore.dev>
References: <201189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201189#issuecomment-1315493985
X-GitHub-Login: zoranbosnjak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't quite understand the part about other platforms and the way to specify the impure path. What platforms do you have in mind? How do you use an impure path on those platforms?

The file format seems correct. There is no difference between that file and the file which is used to access the internet outside of nix.
```
$ diff /etc/ssl/certs/ca-certificates.crt /nix/store/sm1ksdlp0zlkxw5kb1nynrfws1k5d1yx-test/certificates.crt
<no diff output>
```
