From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixosTest`: How to get `stdout`/`stderr` as they come during a `execute` or `succeed`?
Date: Sat, 04 Mar 2023 19:40:23 +0000
Message-ID: <219352.c1454853088@nixpkgs.nixlore.dev>
In-Reply-To: <219352@nixpkgs.nixlore.dev>
References: <219352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219352#issuecomment-1454853088
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like this works (but ugly):
```python
client.succeed("curl --fail http://server/ >&2")
```
