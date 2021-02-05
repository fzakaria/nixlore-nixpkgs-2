From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: fixed darkmode for new qt versions
Date: Fri, 05 Feb 2021 20:21:58 +0000
Message-ID: <112047.c774267379@nixpkgs.nixlore.dev>
In-Reply-To: <112047@nixpkgs.nixlore.dev>
References: <112047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112047#issuecomment-774267379
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is needed anymore: the only missing piece was pyqtwebengine (updated in https://github.com/NixOS/nixpkgs/pull/111973), now all qutebrowser dependencies are at 5.15.2 on both unstable and 20.09. We just have to wait for the channel to update.
