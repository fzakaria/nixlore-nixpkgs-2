From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: init
Date: Tue, 28 Dec 2021 15:42:22 +0000
Message-ID: <152333.c1002164888@nixpkgs.nixlore.dev>
In-Reply-To: <152333@nixpkgs.nixlore.dev>
References: <152333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152333#issuecomment-1002164888
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit stuck right now, if I try to run the test in my nixpkgs directory with `nix-build nixos/tests/webhook.nix`, it errors out:
```
error: The option `services.webhook' does not exist. Definition values:
       - In `<unknown-file>':
           {
             enable = true;
             settings = [
               {
                 execute-command = "touch /tmp/testWebhook";
           ...
(use '--show-trace' to show detailed location information)
```
The documentation isn't that clear...
