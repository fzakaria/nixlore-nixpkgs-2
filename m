From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Control Center crashes when opening Mouse section
Date: Mon, 11 Sep 2023 19:22:06 +0000
Message-ID: <253928.c1714449950@nixpkgs.nixlore.dev>
In-Reply-To: <253928@nixpkgs.nixlore.dev>
References: <253928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253928#issuecomment-1714449950
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running it in the console, it appears that it is missing some GStreamer component:
```
21:21:23.7316       GStreamer-Play[32445]:   ERROR: GstPlay: 'playbin' element not found, please check your setup
```
