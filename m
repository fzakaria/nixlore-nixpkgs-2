From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/immich: init at 1.79.1
Date: Wed, 29 Nov 2023 14:03:06 +0000
Message-ID: <244803.c1831954877@nixpkgs.nixlore.dev>
In-Reply-To: <244803@nixpkgs.nixlore.dev>
References: <244803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244803#issuecomment-1831954877
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The recent release of immich 1.88.x merged the -web component into the backend service. So this module can probably be simplified now.

@oddlama I had a look at updating your module to incorporate this, but didn't manage to make it work. It seems the `immich-web` systemd service can be fully removed and it's config merged with the `immich-server` config. If you get a version running, I can offer help with testing.
