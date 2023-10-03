From: "kostek001" <kostek001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Couldn't open links in vscode/ium-fhs with Brave Browser in KDE Plasma.
Date: Tue, 03 Oct 2023 15:22:09 +0000
Message-ID: <258464.c1745204402@nixpkgs.nixlore.dev>
In-Reply-To: <258464@nixpkgs.nixlore.dev>
References: <258464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258464#issuecomment-1745204402
X-GitHub-Login: kostek001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone with this issue, here is fix:
`
xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
  };
`
