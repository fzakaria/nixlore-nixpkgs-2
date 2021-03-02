From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: waybar: Wrong size of RFKILL event
Date: Tue, 02 Mar 2021 21:17:37 +0000
Message-ID: <114870.c789222497@nixpkgs.nixlore.dev>
In-Reply-To: <114870@nixpkgs.nixlore.dev>
References: <114870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114870#issuecomment-789222497
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like an upstream issue: https://github.com/Alexays/Waybar/issues/994 and will be fixed in the next release: https://github.com/Alexays/Waybar/pull/1015. Could you test with waybar master?

Recommended temporary solution is to disable the `network` and `bluetooth` module.
