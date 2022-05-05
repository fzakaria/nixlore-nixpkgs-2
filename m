From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authenticator: 4.0.3 -> 4.1.1
Date: Thu, 05 May 2022 23:55:20 +0000
Message-ID: <170377.c1119147964@nixpkgs.nixlore.dev>
In-Reply-To: <170377@nixpkgs.nixlore.dev>
References: <170377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170377#issuecomment-1119147964
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might just be incompatibility between system-wide GStreamer plug-ins (`GST_PLUGIN_SYSTEM_PATH_1_0` env var) and libgstreamer used by the app.
