From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tzdata 2020c update breaks some applications
Date: Tue, 10 Nov 2020 15:54:09 +0000
Message-ID: <103317.c724792335@nixpkgs.nixlore.dev>
In-Reply-To: <103317@nixpkgs.nixlore.dev>
References: <103317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103317#issuecomment-724792335
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this should be partially fixed by #102946. There was also another regression in GLib which has been fixed in 30b932e46b13a9ad6640c0429c97c2af20458228.
