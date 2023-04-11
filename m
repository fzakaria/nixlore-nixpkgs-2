From: "adamlwgriffiths" <adamlwgriffiths@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Atom no longer works after upgrading to 22.05
Date: Tue, 11 Apr 2023 08:15:16 +0000
Message-ID: <180204.c1502887005@nixpkgs.nixlore.dev>
In-Reply-To: <180204@nixpkgs.nixlore.dev>
References: <180204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180204#issuecomment-1502887005
X-GitHub-Login: adamlwgriffiths
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue still persists with the almost the same error.
```
$ /nix/store/lzzslgkqg31pfj38alq186xk4zsqrxm6-atom-1.60.0/bin/.atom-wrapped: line 195:  3802 Illegal instruction     (core dumped) nohup "$ATOM_PATH" --executed-from="$(pwd)" --pid=$$ "$@" > "$ATOM_HOME/nohup.out" 2>&1
[3802:0411/181315.429182:FATAL:gpu_data_manager_impl_private.cc(439)] GPU process isn't usable. Goodbye.
```

I suspect this is a low-value issue as Atom has been end-of-life'ed by Microsoft.
