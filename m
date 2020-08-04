From: "mikefaille" <mikefaille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tanka: init at v0.11.1
Date: Tue, 04 Aug 2020 22:54:46 +0000
Message-ID: <94659.c668865092@nixpkgs.nixlore.dev>
In-Reply-To: <94659@nixpkgs.nixlore.dev>
References: <94659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94659#issuecomment-668865092
X-GitHub-Login: mikefaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will change it as soon I join my computer I mean

Le mar. 4 août 2020 18:43, Michael Faille <michael.faille@gmail.com> a
écrit :

> Yessir ! I never saw that. But, I will in the future !
>
> Le mar. 4 août 2020 18:21, Timothy Stott <notifications@github.com> a
> écrit :
>
>> *@timstott* commented on this pull request.
>> ------------------------------
>>
>> In pkgs/applications/networking/cluster/tanka/default.nix
>> <https://github.com/NixOS/nixpkgs/pull/94659#discussion_r465362893>:
>>
>> > @@ -0,0 +1,23 @@
>>
>> +{ buildGoModule, fetchFromGitHub, lib }:
>>
>> +
>>
>> +buildGoModule rec {
>>
>> +  pname = "tanka";
>>
>> +  version = "0.11.1";
>>
>> +
>>
>> +  src = fetchFromGitHub {
>>
>> +    owner = "grafana";
>>
>> +    repo = pname;
>>
>> +    rev = "v${version}";
>>
>> +    sha256 = "0hp10qgalglsdhh6z6v4azh2hsr89mdrv1g5lssfl5jyink409yd";
>>
>> +  };
>>
>> +
>>
>> +  vendorSha256 = "15x8fqz2d2793ivgxpd9jyr34njzi1xpyxdlfyj1b01n2vr3xg4m";
>>
>> +
>>
>>
>> 🙋 Could we please set the package version main.Version=${version} via
>> buildFlagsArray.
>>
>> As an example the gopass package:
>>
>> https://github.com/NixOS/nixpkgs/blob/e3cba5aad991a0f355545fc0b069cbf987b577d0/pkgs/tools/security/gopass/default.nix#L25
>>
>> —
>> You are receiving this because you authored the thread.
>> Reply to this email directly, view it on GitHub
>> <https://github.com/NixOS/nixpkgs/pull/94659#pullrequestreview-461216512>,
>> or unsubscribe
>> <https://github.com/notifications/unsubscribe-auth/AAHO2FHDQBZE5LXUE3PWBB3R7CCU7ANCNFSM4PUMTNOQ>
>> .
>>
>
