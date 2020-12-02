From: "thornycrackers" <thornycrackers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: context menus stop working after opening an URL from the command line
Date: Wed, 02 Dec 2020 04:15:19 +0000
Message-ID: <89701.c736978555@nixpkgs.nixlore.dev>
In-Reply-To: <89701@nixpkgs.nixlore.dev>
References: <89701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89701#issuecomment-736978555
X-GitHub-Login: thornycrackers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a long shot but I've experienced a similar behavior before. When you right click to open the context menu, hold the right click down. Does the context stay open? If it does try hovering over an option and then releasing the button. If this is how your context menu is working you can go to `about:config` in your address bar and then look for `ui.context_menus.after_mouseup` and set it to `true` and see if that fixes the weird behavior. I found this from a reddit thread. 

https://old.reddit.com/r/i3wm/comments/88k0yt/right_mouse_btn_instantly_clicks_first_option_in/
