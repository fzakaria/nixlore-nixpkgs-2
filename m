From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netcdf4: build fails on aarch64-darwin
Date: Tue, 11 Jan 2022 16:34:34 +0000
Message-ID: <128717.c1010146075@nixpkgs.nixlore.dev>
In-Reply-To: <128717@nixpkgs.nixlore.dev>
References: <128717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128717#issuecomment-1010146075
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Googling turned up an (old) result from the GDAL devs saying that such test failures could be ignored, and since all the other tests are passing and the homebrew folks are disabling tests wholesale, perhaps an acceptable workaround is to disable tests on this platform+arch.
