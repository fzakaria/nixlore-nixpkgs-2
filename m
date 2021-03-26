From: "edude03" <edude03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gems: Added mime info path for mimemagic
Date: Fri, 26 Mar 2021 20:52:23 +0000
Message-ID: <117702.c808501759@nixpkgs.nixlore.dev>
In-Reply-To: <117702@nixpkgs.nixlore.dev>
References: <117702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117702#issuecomment-808501759
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @SuperSandro2000, I double checked this and you're right. Not sure why it builds anyway 🤔 Looking at the code it should check that the path is a file but it doesn't.
