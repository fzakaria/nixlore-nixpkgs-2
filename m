From: "tchinmai7" <tchinmai7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goodhosts: init at v1.1.1
Date: Sun, 08 Oct 2023 03:27:53 +0000
Message-ID: <256548.c1751907429@nixpkgs.nixlore.dev>
In-Reply-To: <256548@nixpkgs.nixlore.dev>
References: <256548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256548#issuecomment-1751907429
X-GitHub-Login: tchinmai7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a upstream bug to me, okay if I revert to v1.1.0?

On Oct 7, 2023, at 8:21 PM, Christina Sørensen ***@***.***> wrote:

﻿

@cafkafk commented on this pull request.

fails to build for me:

❯ nix log /nix/store/y0988yjvgr9hnzcfcrlaicpp4329am29-goodhosts-1.1.1.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/y0988yjvgr9hnzcfcrlaicpp4329am29-goodhosts-1.1.1.drv^*'
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/n5dp7i56fr32frw42kwffpvc6snyhiif-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Building subPackage .
go: inconsistent vendoring in /build/source:
        ***@***.***: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        ***@***.***: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        ***@***.***: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        ***@***.***: is explicitly required in go.mod, but not marked as explicit in vend>
        ***@***.***: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        ***@***.***: is explicitly required in go.mod, but not marked as explicit in vendor/module>
        ***@***.***: is explicitly required in go.mod, but not marked as explicit in vendor/modules>
        ***@***.***: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        ***@***.***: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        ***@***.***: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        ***@***.***: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        ***@***.***: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        ***@***.***: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt

        To ignore the vendor directory, use -mod=readonly or -mod=mod.
        To sync the vendor directory, run:
                go mod vendor

—
Reply to this email directly, view it on GitHub<https://urldefense.com/v3/__https://github.com/NixOS/nixpkgs/pull/256548*pullrequestreview-1663149660__;Iw!!GjvTz_vk!V5K09mDMcPUwAC5_znVlCyYGqkH_-jrqkdhI56BRCPUdQSHR3-gG9cjO9FjJRGHowrWfhjvsNOOYNXSHgDo8Lwg$>, or unsubscribe<https://urldefense.com/v3/__https://github.com/notifications/unsubscribe-auth/AQXLJLP2USWCVNPVSWVFDVLX6IL3ZAVCNFSM6AAAAAA5B55WEGVHI2DSMVQWIX3LMV43YUDVNRWFEZLROVSXG5CSMV3GSZLXHMYTMNRTGE2DSNRWGA__;!!GjvTz_vk!V5K09mDMcPUwAC5_znVlCyYGqkH_-jrqkdhI56BRCPUdQSHR3-gG9cjO9FjJRGHowrWfhjvsNOOYNXSHhVpQnds$>.
You are receiving this because you modified the open/close state.Message ID: ***@***.***>
