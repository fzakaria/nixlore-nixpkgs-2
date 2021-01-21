From: "tworitdash" <tworitdash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: impossible to link (ld / clang) liboping on macOS Big Sur 11 Beta
Date: Thu, 21 Jan 2021 17:11:15 +0000
Message-ID: <91748.c764800677@nixpkgs.nixlore.dev>
In-Reply-To: <91748@nixpkgs.nixlore.dev>
References: <91748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91748#issuecomment-764800677
X-GitHub-Login: tworitdash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use the following in the make file of my tool 
`export LD_LIBRARY_PATH=${LD_LIBRARY_PATH}:/usr/local/lib`
And I also get something similar. I don't know how to fix it.

```
ld: library not found for -lgfortran
clang: error: linker command failed with exit code 1 (use -v to see invocation)
```
