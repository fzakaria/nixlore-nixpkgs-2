From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-iot-securetunneling-localproxy: init at 2.0.1
Date: Thu, 09 Sep 2021 08:38:22 +0000
Message-ID: <137163.c915882618@nixpkgs.nixlore.dev>
In-Reply-To: <137163@nixpkgs.nixlore.dev>
References: <137163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137163#issuecomment-915882618
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137163` at c5a54d5b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- aws-iot-securetunneling-localproxy

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/virtualization/aws-iot-securetunneling-localproxy/default.nix:16:15:
```
   |
16 |   patches = [ ./cmake.patch ];
   |               ^
```
