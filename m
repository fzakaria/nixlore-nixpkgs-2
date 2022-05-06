From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spyder broken on 21.11
Date: Fri, 06 May 2022 02:48:56 +0000
Message-ID: <171613.c1119213248@nixpkgs.nixlore.dev>
In-Reply-To: <171613@nixpkgs.nixlore.dev>
References: <171613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171613#issuecomment-1119213248
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stable would need more updates, just applying your changes results in:
```
       > ERROR: Could not find a version that satisfies the requirement ipykernel>=6.9.2; python_version >= "3" (from spyder-kernels) (from versions: none)
       > ERROR: No matching distribution found for ipykernel>=6.9.2; python_version >= "3"
```
Unless it is happy with version 6.4.1 currently in stable? It seems many version constraints are too tight, but I am not familiar enough with ipython/spyder to know this one is justified.
