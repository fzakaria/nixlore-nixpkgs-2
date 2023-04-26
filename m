From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: recoll rclimg @INC
Date: Wed, 26 Apr 2023 12:45:58 +0000
Message-ID: <228314.c1523360643@nixpkgs.nixlore.dev>
In-Reply-To: <228314@nixpkgs.nixlore.dev>
References: <228314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228314#issuecomment-1523360643
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

trying to work around, I found more issues:
- `filters/rclcheckneedretry.sh` checks `bindirs="/usr/bin /usr/local/bin $HOME/bin /opt/*/bin"` which is rather useless on NixOS
- using python alternative `rclimg.py` instead also fails: `RECFILTERROR HELPERNOTFOUND python3:pyexiv2`
