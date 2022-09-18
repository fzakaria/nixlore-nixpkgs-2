From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appstream: 0.15.2 -> 0.15.5
Date: Sun, 18 Sep 2022 16:34:12 +0000
Message-ID: <188568.c1250343819@nixpkgs.nixlore.dev>
In-Reply-To: <188568@nixpkgs.nixlore.dev>
References: <188568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188568#issuecomment-1250343819
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog looks okay, the new override flag works (ran `appstreamcli validate --no-net --override=releases-not-in-order=info data/org.gnome.FileRoller.appdata.xml.in`).
