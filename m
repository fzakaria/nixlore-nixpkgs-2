From: "tshaynik" <tshaynik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jitsi-meet: add default hostname equal to networking.fqdn
Date: Tue, 21 Sep 2021 19:19:39 +0000
Message-ID: <138830.c924311057@nixpkgs.nixlore.dev>
In-Reply-To: <138830@nixpkgs.nixlore.dev>
References: <138830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138830#issuecomment-924311057
X-GitHub-Login: tshaynik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realized this fails if networking.fqdn isn't set, and so the docs don't build properly. This should be documented somewhere, but I don't think this is the best way to do it after all!
