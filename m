From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode.fhs: add buildFHSUserEnv wrapped version
Date: Fri, 09 Oct 2020 06:01:05 +0000
Message-ID: <99968.c705986087@nixpkgs.nixlore.dev>
In-Reply-To: <99968@nixpkgs.nixlore.dev>
References: <99968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99968#issuecomment-705986087
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have gcc in my systemPackages, but when I try and compile a C hello-world from the wrapped vscode terminal gcc returns
```
ld: cannot find crt1.o: No such file or directory
collect2: error: ld returned 1 exit status
```

The bash prompt itself is just the bash default `bash-4.4$`, some hotkeys (ctrl+arrows) and my aliases were not working as well since a lot of the global bashrc stuff doesn't apply to UserEnvs. Some or all of that might be fixable via ~/.bashrc, but I haven't tried.
