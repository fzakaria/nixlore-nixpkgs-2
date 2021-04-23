From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: change systemd network target
Date: Fri, 23 Apr 2021 23:41:08 +0000
Message-ID: <120309.c825994119@nixpkgs.nixlore.dev>
In-Reply-To: <120309@nixpkgs.nixlore.dev>
References: <120309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120309#issuecomment-825994119
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Many Home Assistant integrations pull in information from websites at early stages and therefore need a fully set-up network when they start. If Home Assistant is starts directly after network.target, a connection to the internet might not be established, but it (probably) is after network-online.target. More info: freedesktop.org/wiki/Software/systemd/NetworkTarget

Home-assistant components are usually pretty resilient. What concrete issues do you have that are going to be fixed by this change?
