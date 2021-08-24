From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless-ng: fix web file upload
Date: Tue, 24 Aug 2021 10:35:57 +0000
Message-ID: <135442.c904524921@nixpkgs.nixlore.dev>
In-Reply-To: <135442@nixpkgs.nixlore.dev>
References: <135442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135442#issuecomment-904524921
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we also enable `PrivateTmp`, so the uploaded files do not linger in the temp directory everyone has access to?
