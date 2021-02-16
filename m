From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Tue, 16 Feb 2021 17:01:41 +0000
Message-ID: <109561.c779975399@nixpkgs.nixlore.dev>
In-Reply-To: <109561@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#issuecomment-779975399
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mjlbach I just did and it works great! I only ran into one issue:

```
The option `services.matrix-dendrite.settings.global.server_name' is used but not defined.
```

This option should probably be marked as required, right?

Anyway, hopefully someone from the NixOS team can check and get this merged if everything else is fine. @mjlbach, maybe re-request a review in the reviewers list.
