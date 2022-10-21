From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ImHex finds multiple builtin plugins
Date: Fri, 21 Oct 2022 20:02:29 +0000
Message-ID: <197109.c1287383433@nixpkgs.nixlore.dev>
In-Reply-To: <197109@nixpkgs.nixlore.dev>
References: <197109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197109#issuecomment-1287383433
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possible workaround:
1. Launch imhex with a non-existing file as argument. The "file could not be opened" error message seems to prevent the built-in plugin error message from showing up.
2. Close the error popup
3. Open files via the UI normally.

If imhex crashes, just retry from step 1. If the UI layout is messed up after step 3, reset it via the "Layout" menu option.

This is the "Loaded Plugins" table when using this workaround:
![image](https://user-images.githubusercontent.com/11077553/197279108-e8ddecb9-192b-48fe-bce3-6cd35f24f778.png)
