From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vala: 0.54.3 -> 0.54.5
Date: Fri, 31 Dec 2021 21:33:00 +0000
Message-ID: <152992.r842302457@nixpkgs.nixlore.dev>
In-Reply-To: <152992@nixpkgs.nixlore.dev>
References: <152992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152992#pullrequestreview-842302457
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look about right:

> (https://ftp.gnome.org/pub/GNOME/sources/vala/0.54/vala-0.54.4.news)
> Vala 0.54.4
> ===========
>  * Various improvements and bug fixes:
>   - codegen:
>     + Use CCodeConstant for member access of constant symbol
>     + Emit constants without initializer list in defines section [#440 <https://gitlab.gnome.org/GNOME/vala/issues/440>]
>     + Add and use CCodeConstantIdentifier for accessing constants
>     + Check required length of enum type name for GType support
>     + Add missing check while overriding virtual async interface methods [#852 <https://gitlab.gnome.org/GNOME/vala/issues/852>]
>     + Drop inconsistent space for ObjectType parameters
>     + Accept CCode.type attribute on parameters [#876 <https://gitlab.gnome.org/GNOME/vala/issues/876>]
>     + Fix CCodeUnaryExpression.write() for PREFIX_INCREMENT/PREFIX_DECREMENT
>   - vala:
>     + Improve error message for invalid handler of dynamic signal
>     + Using SignalHandler.disconnect() is required for dynamic signals
>     + Check for unavailable value-type of variable initializer [#1253 <https://gitlab.gnome.org/GNOME/vala/issues/1253>]
>     + Add [Profile] as known attribute for methods
>     + Report error on missing gio-2.0 package for async constructors
>     + Fix signals with generic return
>     + parser: Split out Parser.parse_switch_section_statement()
>     + parser: Better handling of misplaced switch sections [#1246 <https://gitlab.gnome.org/GNOME/vala/issues/1246>]
>   - genie:
>     + Amend text of indent and dedent for error messages [#497 <https://gitlab.gnome.org/GNOME/vala/issues/497>]
>     + Accept INTERR token before type arguments when parsing type [#1245 <https://gitlab.gnome.org/GNOME/vala/issues/1245>]
>     + Properly handle plain "get" or "set" property accessors [#1248 <https://gitlab.gnome.org/GNOME/vala/issues/1248>]
>     + "exception" is the expected string for TokenType.ERRORDOMAIN
>     + Accept accessibility/async modifiers on "construct" creation methods [#1235 <https://gitlab.gnome.org/GNOME/vala/issues/1235>]
>   - girparser: Accept "sealed" for transformed records and compact classes
>   - gtkmodule: Improve error message for invalid signal element in ui-file
>   - build: Add "test-update" which passed UPDATE_EXPECTED=1 to refresh c-expected
>   - tests: Rename colliding test cases to avoid conflicts
>
>  * Bindings:
>   - alsa: Add more API and fix a few things
>   - gnome-desktop-3.0: Some parameter fixes
>   - gstreamer: Cherry-pick bindings fixes from 0.56
>   - gstreamer-base-1.0: Some parameter fixes [#1255 <https://gitlab.gnome.org/GNOME/vala/issues/1255>]
>   - gtk4: Update to 4.5.0~cd9b7307
>   - pango: Cherry-pick bindings fixes from 0.56
>
>
> (https://ftp.gnome.org/pub/GNOME/sources/vala/0.54/vala-0.54.5.news)
> Vala 0.54.5
> ===========
>  * Various improvements and bug fixes:
>   - codegen:
>     + Correctly handle chain up of struct creation methods [#1264 <https://gitlab.gnome.org/GNOME/vala/issues/1264>]
>     + Use a dedicated EmitContext for _variant_get*() functions
>     + gtkmodule: Handle nested closure elements and bind them accordingly [#1262 <https://gitlab.gnome.org/GNOME/vala/issues/1262>]
>   - vala:
>     + NullLiteral is not a valid argument for string concatenation [#1260 <https://gitlab.gnome.org/GNOME/vala/issues/1260>]
>     + Set is_yield_expression in async context when chaining up to async base ctor
>     + Report statement parsing error if it is not meant to be an expression [#1261 <https://gitlab.gnome.org/GNOME/vala/issues/1261>]
>     + girparser: Avoid possibily creating duplicated attributes
>   - vapigen.m4: use $PKG_CONFIG_SYSROOT_DIR
>
>  * Bindings:
>   - glib-2.0: Always use the actual C type for CCode.array_length_type
>   - gstreamer: Cherry-pick bindings fixes from 0.56
>   - gstreamer-1.0: Unskip the ElementFactory.make/create_full() symbols
>

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
