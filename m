From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `julia_17-bin` build failure on x86_64-linux as of `e517a35b`
Date: Wed, 16 Mar 2022 20:12:38 +0000
Message-ID: <164424.c1069572981@nixpkgs.nixlore.dev>
In-Reply-To: <164424@nixpkgs.nixlore.dev>
References: <164424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164424#issuecomment-1069572981
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the previous issue is a weird EOF (hm, OoM could make some sennse if one end of a pipe went away). I am pretty sure the real error is actually above what you quoted in the second run; actually would be compatible with the same EOF error…
