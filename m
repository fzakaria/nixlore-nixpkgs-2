From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] listenbrainz-mpd: init at 2.0.2
Date: Tue, 14 Feb 2023 01:26:02 +0000
Message-ID: <216227.c1428966041@nixpkgs.nixlore.dev>
In-Reply-To: <216227@nixpkgs.nixlore.dev>
References: <216227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216227#issuecomment-1428966041
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failing on darwin
```
= note: ld: framework not found Security
```
This can be normally fixed by conditionally adding the required frameworks  to buildInputs.
