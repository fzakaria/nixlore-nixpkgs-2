From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.humanize: 3.1.0 -> 3.2.0
Date: Sat, 20 Mar 2021 12:28:32 +0000
Message-ID: <116957.c803303778@nixpkgs.nixlore.dev>
In-Reply-To: <116957@nixpkgs.nixlore.dev>
References: <116957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116957#issuecomment-803303778
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://nixos.org/manual/nixpkgs/stable/#chap-reviewing-contributions

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on *x86-64*
- [ ] executables tested on ARCHITECTURE: *none*
- [x] ~all~ some depending packages build: `agda-pkg`, `sourcehut`, `todoman`, `pgcli`, `magic-wormhole`, `radish-bdd`, `maya`, `klaus`

More:

- [x] checked package license: still MIT license
- [x] tested with a private package that prints partition sizes with `humanize`

##### Possible improvements


##### Comments

* The build process yields the warning

  ```
  tests/test_i18n.py::test_i18n
    /build/humanize-3.2.0/src/humanize/i18n.py:118: DeprecationWarning: Plural value must be an integer, got float
        return get_translation().ngettext(message, plural, num)
  ```

  I don't know if this indicates any trouble.  Other than that, there are no appearent problems.
