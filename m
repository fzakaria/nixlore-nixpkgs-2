From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] authenticator: init at 4.0.3
Date: Mon, 03 May 2021 04:52:57 +0000
Message-ID: <121542.c831018067@nixpkgs.nixlore.dev>
In-Reply-To: <121542@nixpkgs.nixlore.dev>
References: <121542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121542#issuecomment-831018067
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the trace, it looks like one of the GST elements is missing. I would bet zbar since we made it off by default. https://gitlab.gnome.org/World/Authenticator/-/blob/4.0.3/src/widgets/camera.rs#L215-222
