From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: unbreak by adding some more explicit dependencies
Date: Sun, 24 Apr 2022 16:58:46 +0000
Message-ID: <170106.c1107878652@nixpkgs.nixlore.dev>
In-Reply-To: <170106@nixpkgs.nixlore.dev>
References: <170106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170106#issuecomment-1107878652
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the WebUI is broken with the current nixpkgs build anyway:

```
2022-04-24 18:57:23 INFO     web_server_daemon                 Registering WebUI v2
2022-04-24 18:57:23 CRITICAL webui                         Failed to start web ui, this can happen if you are running from GitHub version and forgot to run the web ui build, see https://flexget.com/Web-UI for instructions
```
