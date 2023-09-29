From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode/vscodium: Random crashes
Date: Fri, 29 Sep 2023 08:09:33 +0000
Message-ID: <237978.c1740484644@nixpkgs.nixlore.dev>
In-Reply-To: <237978@nixpkgs.nixlore.dev>
References: <237978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237978#issuecomment-1740484644
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SebTM I have the same issue, this is most likely related to https://github.com/microsoft/vscode/issues/184124. The temporary fix to keep using Wayland is by setting `"window.titleBarStyle": "custom"` in the user settings. If you're using the home-manager module for vscode, it's `programs.vscode.userSettings."window.titleBarStyle" = "custom";`.
