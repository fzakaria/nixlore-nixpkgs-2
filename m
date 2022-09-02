From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst-plugins-bad cannot use nvcodec by default
Date: Fri, 02 Sep 2022 05:00:29 +0000
Message-ID: <189217.c1235067861@nixpkgs.nixlore.dev>
In-Reply-To: <189217@nixpkgs.nixlore.dev>
References: <189217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189217#issuecomment-1235067861
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yea, to be completely honest, cuda is outside of my domain of expertise. But if just the nvidia drivers suffice then we should probably ensure that the gstreamer packages use the opengl path.
