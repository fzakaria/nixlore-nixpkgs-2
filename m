From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upscayl: init at 2.0.1
Date: Sat, 18 Mar 2023 00:12:53 +0000
Message-ID: <192465.c1474535390@nixpkgs.nixlore.dev>
In-Reply-To: <192465@nixpkgs.nixlore.dev>
References: <192465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192465#issuecomment-1474535390
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can see the .desktop entry in my app menu. However, it points to `upscayl` whereas the executable name is now `upscayl-2.0.1`. I guess you can just specify `name = upscayl` in appimageTools.wrapType2.
