From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Improved module errors
Date: Thu, 17 Sep 2020 13:28:53 +0000
Message-ID: <98155.c694233704@nixpkgs.nixlore.dev>
In-Reply-To: <98155@nixpkgs.nixlore.dev>
References: <98155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98155#issuecomment-694233704
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is really great, and the evaluation performance report indicates this is basically free -- nice!

One concern: `- In `/etc/nixos/configuration.nix': <δ:openssh-8.3p1>` uses the `δ` symbol. However, as an uneducated plebe I didn't know what `δ` was, and didn't know how to ask about it beyond "what is this funny symbol?". I think it would be better to use Nix repl's description:
```«derivation /nix/store/4pmrswlhqyclwpv12l1h7mr9qkfhpd1c-hello-2.10.drv»```
I like this option better because it is a word somebody can say without needing to know more than English. (@Infinisil suggested this specific change in a chat with him.)
