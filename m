From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxMainline: 1.25.1 -> 1.25.2
Date: Wed, 16 Aug 2023 13:34:32 +0000
Message-ID: <249536.c1680617738@nixpkgs.nixlore.dev>
In-Reply-To: <249536@nixpkgs.nixlore.dev>
References: <249536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249536#issuecomment-1680617738
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest versions of Nginx Mainline do not require QUIC support in OpenSSL. Maybe add HTTP3 support to Nginx Mainline by default and remove Nginx Quic?
