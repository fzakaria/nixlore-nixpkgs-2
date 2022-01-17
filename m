From: "foaw" <foaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlauncher: init at 2.839
Date: Mon, 17 Jan 2022 04:16:00 +0000
Message-ID: <152744.c1014125073@nixpkgs.nixlore.dev>
In-Reply-To: <152744@nixpkgs.nixlore.dev>
References: <152744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152744#issuecomment-1014125073
X-GitHub-Login: foaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's worse, they have been seen deleting competitors' servers from `servers.dat`—the user's local database of saved servers—and adding other servers that paid them, without the user's knowledge. There's [an article](https://minecraftmain.ru/2018/02/tlauncher-story) about this from Igor Fromgate, the proofreader of the Russian translation of Minecraft. Use [DeepL](https://deepl.com) for a better translation.

We are particularly interested in the two parts of the article entitled "Server Ads in TLauncher" (`Реклама серверов в TLauncher`)  and "Blacklisting of Servers" (`Чёрный список серверов`):

> Advertising sales are handled by "manager Alice" and here are the current advertising rates _(note: the following is a partial translation of the administration messages from 2018; the conversion of roubles into dollars is done by me)_:
> 
>> It is now possible to place advertisements in the second tab for a day. _(Note: the following are prices for adding to the "More servers" tab)_
>> 
>> - one weekday: 1000 rubles _(13.10 USD)_
>> - one weekend day: 1200 rubles _(15.71 USD)_
>> - a week: 5000 rubles _(65.48 USD)_
>> 
>> On the main page (in the tab "Recommended servers"):
>> 
>> - one weekday: 2500 rubles _(32.74 USD)_
>> - one weekend day: 3000 rubles _(39.29 USD)_

> In addition to the "add server to server list" feature, TLauncher also hides the opposite feature. The launcher can remove certain addresses from the server list. This blacklist is loaded by the launcher from the following links _(note: the files are still present)_:
> 
> - http://repo.tlauncher.org/update/downloads/configs/servers.json
> - https://tlauncher.org/repo/update/downloads/configs/servers.json
> - http://ru-m.org/update/downloads/configs/servers.json
>
> At the time of writing, there were 13 servers on these lists _(note: including duplicates, 135 as of today)_.
>
> If you add any of the servers to Minecraft and then restart it, TLauncher will neatly remove those servers from the list the next time you start the game. In other words, the next time the player starts the game, he will not find the server and will have to add it again or play on some other server.
>
> A source told me that the blacklist is used as a form of tying servers to advertisements. That is, when a server stops buying advertising, it is removed from the clients of the players who were playing on it in order to force the server owners to pay for advertising again. I couldn't find any confirmation of this theory, but what I found out from some of the server owners wasn't much better.

The article also tells of DDoS attacks, partnerships, and a few stories of former partners whose servers are now blacklisted.

That was a long time ago, four years ago. Their approach to business may have changed in that time, but I think it needs investigation. Sorry in advance, can't help with that at the moment, very busy lately.
