From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Wed, 05 Jul 2023 14:01:21 +0000
Message-ID: <201562.c1621823269@nixpkgs.nixlore.dev>
In-Reply-To: <201562@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#issuecomment-1621823269
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(23.11 * I meant)

Le mer. 5 juil. 2023 à 16:00, Ryan Lahfa ***@***.***> a écrit :

> I think anyone should be free to take this PR and finish it in a new one,
> OP seems unfortunately away.
>
> I can shepherd and review and test the whole PR, I'd love to see it for
> 23.05.
>
> Le mer. 5 juil. 2023 à 15:51, lewo ***@***.***> a écrit :
>
>> ***@***.**** commented on this pull request.
>> ------------------------------
>>
>> In nixos/modules/services/monitoring/osquery/default.nix
>> <https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1253143143>:
>>
>> > @@ -0,0 +1,78 @@
>> +{ config, lib, pkgs, ... }:
>> +
>> +with builtins;
>> +with lib;
>> +let
>> +  cfg = config.services.osquery;
>> +  flags = import ./flags.nix { inherit cfg lib pkgs; };
>> +in
>> +{
>> +  options.services.osquery = {
>> +    enable = mkEnableOption (mdDoc "osqueryd daemon");
>> +
>> +    config = mkOption {
>>
>> It now settings.
>>
>> —
>> Reply to this email directly, view it on GitHub
>> <https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1253143143>,
>> or unsubscribe
>> <https://github.com/notifications/unsubscribe-auth/AACMZRDUQLM5APWZ6A24TBLXOVWP3ANCNFSM6AAAAAASCXP7XY>
>> .
>> You are receiving this because you commented.Message ID:
>> ***@***.***>
>>
>
