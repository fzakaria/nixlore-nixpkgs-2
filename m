From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some builds fail with invalid gcc flag "-Xarch_x86_64" (Linux+CMake+PCH)
Date: Sat, 08 Aug 2020 10:15:46 +0000
Message-ID: <94905.c670855062@nixpkgs.nixlore.dev>
In-Reply-To: <94905@nixpkgs.nixlore.dev>
References: <94905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94905#issuecomment-670855062
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I expect that all CMake packages that use `target_precompile_headers` are affected. (Very few I suppose, since this feature was added in CMake 3.16.) Currently I'm bisecting CMake.
