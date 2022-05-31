From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonvpn-gui error: No modules named 'dbus'
Date: Tue, 31 May 2022 12:56:13 +0000
Message-ID: <175512.c1142100919@nixpkgs.nixlore.dev>
In-Reply-To: <175512@nixpkgs.nixlore.dev>
References: <175512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175512#issuecomment-1142100919
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Obikawa I see you are using an outdated version of `protonvpn-gui` (#172939 should deal with the Python `dbus` library and #174968 deals with the version bump). Can you please try it from unstable to see if the issue still persists?
