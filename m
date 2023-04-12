From: "MGlolenstine" <MGlolenstine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shell_gpt: 0.7.3 -> 0.8.8
Date: Wed, 12 Apr 2023 14:20:32 +0000
Message-ID: <225840.c1505366311@nixpkgs.nixlore.dev>
In-Reply-To: <225840@nixpkgs.nixlore.dev>
References: <225840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225840#issuecomment-1505366311
X-GitHub-Login: MGlolenstine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Magellol 
I think there's an issue with the period you're adding to the end of the `nix-build` command.

Something like this should work.
```
nixpkgs on  shellgpt
❯ nix-build -A shell_gpt
/nix/store/k8zbbfjc83xhrz5wsy06751x3jr7bvm7-shell_gpt-0.8.8

nixpkgs on  shellgpt
❯ ./result/bin/sgpt
```

(Note, I'm on NixOS, but the above should be the same.)
