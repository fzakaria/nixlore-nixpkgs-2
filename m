From: "jmada" <jmada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quickemu: fails w/ "Couldn't find current GLX or EGL context"
Date: Fri, 19 Apr 2024 20:15:31 +0000
Message-ID: <231561.c2067225774@nixpkgs.nixlore.dev>
In-Reply-To: <231561@nixpkgs.nixlore.dev>
References: <231561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231561#issuecomment-2067225774
X-GitHub-Login: jmada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding  --display spice worked for me.
quickemu --vm macos-catalina.conf --display spice
