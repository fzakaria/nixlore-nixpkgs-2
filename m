From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Miniflux: Permissions in systemd service make it difficult to use UNIX sockets
Date: Sun, 10 Aug 2025 19:42:07 +0000
Message-ID: <177284.c3172851177@nixpkgs.nixlore.dev>
In-Reply-To: <177284@nixpkgs.nixlore.dev>
References: <177284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177284#issuecomment-3172851177
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> {
>   # mkForce is your friend
>   systemd.services.miniflux.serviceConfig.RuntimeDirectoryMode = lib.mkForce "0755";
> }
> ```

For what it's worth: I can confirm that this works.
