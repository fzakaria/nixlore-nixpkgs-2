From: "drzymalanet" <drzymalanet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest ansible fails to run with "unsupported locale setting"
Date: Wed, 09 Oct 2024 07:24:22 +0000
Message-ID: <223151.c2401538951@nixpkgs.nixlore.dev>
In-Reply-To: <223151@nixpkgs.nixlore.dev>
References: <223151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223151#issuecomment-2401538951
X-GitHub-Login: drzymalanet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had this issue with vs code ansible plugin with conjunction to **ansible-lint**. The solution for me was to change this in the plugin config:
```
"ansible.validation.lint.path": "LC_ALL=C.UTF-8 ansible-lint"
```
