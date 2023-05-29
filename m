From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/sshd: print the offending keys when we detect duplicate sshd config keys.
Date: Mon, 29 May 2023 17:47:56 +0000
Message-ID: <234755.c1567381916@nixpkgs.nixlore.dev>
In-Reply-To: <234755@nixpkgs.nixlore.dev>
References: <234755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234755#issuecomment-1567381916
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for easier visibility, thats how an error may look like:
```console
       Failed assertions:
       - Duplicate sshd config key; does your capitalization match the option's? Duplicate keys: (KbdInteractiveAuthentication, kbdInteractiveAuthentication), (PasswordAuthentication, passwordAuthentication)
(use '--show-trace' to show detailed location information)

```
