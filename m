From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: build with nss by default for signature support
Date: Tue, 25 May 2021 08:36:11 +0000
Message-ID: <124294.c847671968@nixpkgs.nixlore.dev>
In-Reply-To: <124294@nixpkgs.nixlore.dev>
References: <124294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124294#issuecomment-847671968
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the closure size increase is negligible so we might not even need to make it configurable.

```
/nix/store/pyyjachkrchixg7j6ka9aj21vl9jpslb-poppler-glib-21.05.0	 100.3M
/nix/store/aw2l5sr4l1mpa9ddwwymy27582d68f86-poppler-glib-21.05.0	 109.3M
/nix/store/mgh178wkbwvjabm20ivdydksg29irc07-poppler-qt5-21.05.0	 282.7M
/nix/store/9fhr9w6wsrq5gsdx00gjbclkp3f1qy6l-poppler-qt5-21.05.0	 288.1M
```
