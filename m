From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless-ng: fix web file upload
Date: Tue, 24 Aug 2021 10:48:38 +0000
Message-ID: <135442.c904532148@nixpkgs.nixlore.dev>
In-Reply-To: <135442@nixpkgs.nixlore.dev>
References: <135442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135442#issuecomment-904532148
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`PrivateTmp` is already enabled for all paperless services, which is the reason for the bug fixed by this PR.
