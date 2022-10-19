From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vdirsyncer: init
Date: Wed, 19 Oct 2022 20:36:49 +0000
Message-ID: <161640.r1148240859@nixpkgs.nixlore.dev>
In-Reply-To: <161640@nixpkgs.nixlore.dev>
References: <161640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161640#pullrequestreview-1148240859
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

from the log:

```
 Explanation: The documentation contains descriptions, examples, or defaults written in DocBook. NixOS is in the process of migrating from DocBook to Markdown, and DocBook is disallowed for in-tree modules. To change your contribution to use Markdown, apply mdDoc and literalMD. For example:

  example.foo = mkOption {
    description = lib.mdDoc ''your description'';
    defaultText = lib.literalMD ''your description of default'';
  }

  example.enable = mkEnableOption (lib.mdDoc ''your thing'');
```
