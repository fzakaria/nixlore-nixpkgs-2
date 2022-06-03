From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esptool: 3.3.1 -> 4.4
Date: Fri, 03 Jun 2022 23:59:15 +0000
Message-ID: <173431.c1146465988@nixpkgs.nixlore.dev>
In-Reply-To: <173431@nixpkgs.nixlore.dev>
References: <173431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173431#issuecomment-1146465988
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this will be a blocker, since the API has changed somewhat and the esphome CI shows the entrypoint isn't the same anymore.

```
### File esphome/__main__.py
Error: esphome/__main__.py:245: [E1101(no-member), upload_using_esptool.run_esptool] Module 'esptool' has no '_main' member
