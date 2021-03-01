From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libabigail: 1.8 -> 1.8.2
Date: Mon, 01 Mar 2021 11:44:36 +0000
Message-ID: <114736.r600646405@nixpkgs.nixlore.dev>
In-Reply-To: <114736@nixpkgs.nixlore.dev>
References: <114736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114736#pullrequestreview-600646405
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look okay:

> 1.8.2
> =====
> Dodji Seketeli (8):
> - Define a constant for SIGSTKSZ which is no more constant glibc >= 2.33.9000
> - Bug 26992 - Try harder to resolve declaration-only classes
> - Ignore duplicated functions and those not associated with ELF symbols
> - Better sorting of (anonymous) types in ABIXML files
> - dwarf-reader: Keep stable order when de-duplicating class definitions
> - Bug 27165 - Better support multi-language binaries
> - Bug 27331 - Data member offset change not considered local
> - Bug 27267 - Better support for opaque enum types
> 
> 1.8.1
> =====
> Dodji Seketeli (13):
> - configure: add --enable-rpm415 option
> - Add check-self-compare to release regression testing
> - Update the Changelog for 1.8
> - Update NEWS file for 1.8
> - ir: Add better comments to types_have_similar_structure
> - mainpage: Update web page for 1.8 release
> - Bug 26992 - Try harder to resolve declaration-only classes
> - Bug 27204 -  potential loss of some aliased ELF function symbols
> - Ignore duplicated functions and those not associated with ELF symbols
> - Bug 27236 - Pointer comparison wrongly fails because of typedef change
> - Bug 27233 - fedabipkgdiff fails on package gnupg2 from Fedora 33
> - Bug 27232 - fedabipkgdiff fails on gawk from Fedora 33
> - dwarf-reader: Support fast DW_FORM_line_strp string comparison
> - gen-changelog.py: Update call to subprocess.Popen & cleanup
> - Bug 27255 - fedabipkgdiff fails on nfs-utils on Fedora 33
> 
> Giuliano Procida (3):
> - abidiff: support --dump-diff-tree with --leaf-changes-only
> - ir: Arrays are indirect types for type structure similarity purposes
> - Add qualifier / typedef / array / pointer test
> 
> Matthias Maennich (2):
> - abg-ir: Optimize calls to std::string::find() for a single char.
> - abipkgdiff: Address operator precedence warning

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
