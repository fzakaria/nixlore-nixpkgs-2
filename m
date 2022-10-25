From: "sinavir" <sinavir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Musescore: make QT_QPA_PLATFORM env var overridable
Date: Tue, 25 Oct 2022 15:05:14 +0000
Message-ID: <197747.c1290714606@nixpkgs.nixlore.dev>
In-Reply-To: <197747@nixpkgs.nixlore.dev>
References: <197747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197747#issuecomment-1290714606
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vandenoever @turion  @doronbehar This change change fixes an issue when trying to execute musescore without a graphical interface. Thus we can override `QT_QPA_PLATFORM`, setting it to `offscreen` and allowing to launch musescore as au cli
