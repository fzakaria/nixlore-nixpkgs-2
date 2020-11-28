From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] highlight: 3.57 -> 3.58
Date: Sat, 28 Nov 2020 16:06:33 +0000
Message-ID: <101342.c735249606@nixpkgs.nixlore.dev>
In-Reply-To: <101342@nixpkgs.nixlore.dev>
References: <101342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101342#issuecomment-735249606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/jpvs302q7g1mr42vvirnarmias7kl05z-public-inbox-1.2.0.tar.gz
source root is public-inbox-1.2.0
setting SOURCE_DATE_EPOCH to timestamp 1572750437 of file public-inbox-1.2.0/t/xcpdb-reshard.t
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/izyjillqgl3vs335rnyv2inajs1wajsg-raw
patching file lib/PublicInbox/NNTP.pm
Hunk #1 succeeded at 258 (offset 38 lines).
patching file t/nntp.t
Hunk #1 succeeded at 73 (offset 4 lines).
Hunk #2 succeeded at 83 (offset 4 lines).
applying patch /nix/store/56qp77yxz7rni08kx067y9wcr3rzw40h-0002-msgtime-drop-Date-Parse-for-RFC2822.patch
patching file lib/PublicInbox/MsgTime.pm
patching file t/msgtime.t
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
patching ./t/main-bin/spamc...
patching ./t/hl_mod.t...
patching ./t/git-http-backend.psgi...
patching ./t/fail-bin/spamc...
patching ./t/check-www-inbox.perl...
patching ./scripts/xhdr-num2mid...
patching ./scripts/ssoma-replay...
patching ./scripts/slrnspool2maildir...
patching ./scripts/report-spam...
patching ./scripts/import_vger_from_mbox...
patching ./scripts/import_slrnspool...
patching ./scripts/import_maildir...
patching ./scripts/edit-sa-prefs...
patching ./scripts/dupe-finder...
patching ./scripts/dc-dlvr...
patching ./script/public-inbox.cgi...
patching ./script/public-inbox-xcpdb...
patching ./script/public-inbox-watch...
patching ./script/public-inbox-purge...
patching ./script/public-inbox-nntpd...
patching ./script/public-inbox-mda...
patching ./script/public-inbox-learn...
patching ./script/public-inbox-init...
patching ./script/public-inbox-index...
patching ./script/public-inbox-httpd...
patching ./script/public-inbox-edit...
patching ./script/public-inbox-convert...
patching ./script/public-inbox-compact...
patching ./examples/unsubscribe.psgi...
patching ./examples/unsubscribe.milter...
patching ./examples/public-inbox.psgi...
patching ./examples/newswww.psgi...
patching ./examples/highlight.psgi...
patching ./examples/grok-pull.post_update_hook.sh...
patching ./examples/cgit.psgi...
patching ./examples/cgi-webrick.rb...
patching ./ci/run.sh...
patching ./ci/profiles.sh...
patching ./ci/deps.perl...
patching ./certs/create-certs.perl...
patching ./Makefile.PL...
patching ./Documentation/txt2pre...
patching ./Documentation/standards.perl...
patching ./Documentation/mknews.perl...
patching ./Documentation/extman.perl...
Checking if your kit is complete...
Looks good
Generating a Unix-style Makefile
Writing Makefile for PublicInbox
Writing MYMETA.yml and MYMETA.json
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: SHELL=/nix/store/516z50fm1jbpcl32qnzy7kynrh0vl22w-bash-4.4-p23/bin/bash
fatal: not a git repository (or any parent up to mount point /)
Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
fatal: not a git repository (or any parent up to mount point /)
Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
cp lib/PublicInbox/HTTPD/Async.pm blib/lib/PublicInbox/HTTPD/Async.pm
cp lib/PublicInbox/Linkify.pm blib/lib/PublicInbox/Linkify.pm
cp lib/PublicInbox/HTTPD.pm blib/lib/PublicInbox/HTTPD.pm
cp lib/PublicInbox/Mbox.pm blib/lib/PublicInbox/Mbox.pm
cp lib/PublicInbox/Filter/Vger.pm blib/lib/PublicInbox/Filter/Vger.pm
cp lib/PublicInbox/InboxWritable.pm blib/lib/PublicInbox/InboxWritable.pm
cp lib/PublicInbox/Listener.pm blib/lib/PublicInbox/Listener.pm
cp lib/PublicInbox/Config.pm blib/lib/PublicInbox/Config.pm
cp lib/PublicInbox/Inbox.pm blib/lib/PublicInbox/Inbox.pm
cp lib/PublicInbox/Filter/RubyLang.pm blib/lib/PublicInbox/Filter/RubyLang.pm
cp lib/PublicInbox/DSPoll.pm blib/lib/PublicInbox/DSPoll.pm
cp lib/PublicInbox/Filter/SubjectTag.pm blib/lib/PublicInbox/Filter/SubjectTag.pm
cp lib/PublicInbox/MID.pm blib/lib/PublicInbox/MID.pm
cp lib/PublicInbox/MsgIter.pm blib/lib/PublicInbox/MsgIter.pm
cp lib/PublicInbox/Hval.pm blib/lib/PublicInbox/Hval.pm
cp lib/PublicInbox/AltId.pm blib/lib/PublicInbox/AltId.pm
cp lib/PublicInbox/HlMod.pm blib/lib/PublicInbox/HlMod.pm
cp lib/PublicInbox/Cgit.pm blib/lib/PublicInbox/Cgit.pm
cp lib/PublicInbox/Lock.pm blib/lib/PublicInbox/Lock.pm
cp lib/PublicInbox/Admin.pm blib/lib/PublicInbox/Admin.pm
cp lib/PublicInbox/DSKQXS.pm blib/lib/PublicInbox/DSKQXS.pm
cp lib/PublicInbox/Git.pm blib/lib/PublicInbox/Git.pm
cp lib/PublicInbox/Address.pm blib/lib/PublicInbox/Address.pm
cp lib/PublicInbox/Filter/Gmane.pm blib/lib/PublicInbox/Filter/Gmane.pm
cp lib/PublicInbox/MDA.pm blib/lib/PublicInbox/MDA.pm
cp lib/PublicInbox/GitHTTPBackend.pm blib/lib/PublicInbox/GitHTTPBackend.pm
cp lib/PublicInbox/ContentId.pm blib/lib/PublicInbox/ContentId.pm
cp lib/PublicInbox/GetlineBody.pm blib/lib/PublicInbox/GetlineBody.pm
cp lib/PublicInbox/DS.pm blib/lib/PublicInbox/DS.pm
cp lib/PublicInbox/Daemon.pm blib/lib/PublicInbox/Daemon.pm
cp lib/PublicInbox/MIME.pm blib/lib/PublicInbox/MIME.pm
cp lib/PublicInbox/EvCleanup.pm blib/lib/PublicInbox/EvCleanup.pm
cp lib/PublicInbox/Import.pm blib/lib/PublicInbox/Import.pm
cp lib/PublicInbox/Feed.pm blib/lib/PublicInbox/Feed.pm
cp lib/PublicInbox/HTTP.pm blib/lib/PublicInbox/HTTP.pm
cp lib/PublicInbox/ExtMsg.pm blib/lib/PublicInbox/ExtMsg.pm
cp lib/PublicInbox/Emergency.pm blib/lib/PublicInbox/Emergency.pm
cp lib/PublicInbox/AdminEdit.pm blib/lib/PublicInbox/AdminEdit.pm
cp lib/PublicInbox/Filter/Base.pm blib/lib/PublicInbox/Filter/Base.pm
cp lib/PublicInbox/Filter/Mirror.pm blib/lib/PublicInbox/Filter/Mirror.pm
cp lib/PublicInbox/Qspawn.pm blib/lib/PublicInbox/Qspawn.pm
cp lib/PublicInbox/NNTPD.pm blib/lib/PublicInbox/NNTPD.pm
cp lib/PublicInbox/NNTP.pm.orig blib/lib/PublicInbox/NNTP.pm.orig
cp lib/PublicInbox/ViewVCS.pm blib/lib/PublicInbox/ViewVCS.pm
cp lib/PublicInbox/SearchThread.pm blib/lib/PublicInbox/SearchThread.pm
cp lib/PublicInbox/SaPlugin/ListMirror.pm blib/lib/PublicInbox/SaPlugin/ListMirror.pm
cp lib/PublicInbox/Msgmap.pm blib/lib/PublicInbox/Msgmap.pm
cp lib/PublicInbox/ProcessPipe.pm blib/lib/PublicInbox/ProcessPipe.pm
cp lib/PublicInbox/SearchView.pm blib/lib/PublicInbox/SearchView.pm
cp lib/PublicInbox/NewsWWW.pm blib/lib/PublicInbox/NewsWWW.pm
cp lib/PublicInbox/WWW.pod blib/lib/PublicInbox/WWW.pod
cp lib/PublicInbox/UserContent.pm blib/lib/PublicInbox/UserContent.pm
cp lib/PublicInbox/SolverGit.pm blib/lib/PublicInbox/SolverGit.pm
cp lib/PublicInbox/WWW.pm blib/lib/PublicInbox/WWW.pm
cp lib/PublicInbox/NNTP.pm blib/lib/PublicInbox/NNTP.pm
cp lib/PublicInbox/Spamcheck.pm blib/lib/PublicInbox/Spamcheck.pm
cp lib/PublicInbox/Spamcheck/Spamc.pm blib/lib/PublicInbox/Spamcheck/Spamc.pm
cp lib/PublicInbox/SpawnPP.pm blib/lib/PublicInbox/SpawnPP.pm
cp lib/PublicInbox/OverIdx.pm blib/lib/PublicInbox/OverIdx.pm
cp lib/PublicInbox/Search.pm blib/lib/PublicInbox/Search.pm
cp lib/PublicInbox/Tmpfile.pm blib/lib/PublicInbox/Tmpfile.pm
cp lib/PublicInbox/SearchMsg.pm blib/lib/PublicInbox/SearchMsg.pm
cp lib/PublicInbox/SaPlugin/ListMirror.pod blib/lib/PublicInbox/SaPlugin/ListMirror.pod
cp lib/PublicInbox/NNTPdeflate.pm blib/lib/PublicInbox/NNTPdeflate.pm
cp lib/PublicInbox/V2Writable.pm blib/lib/PublicInbox/V2Writable.pm
cp lib/PublicInbox/Over.pm blib/lib/PublicInbox/Over.pm
cp lib/PublicInbox/MsgTime.pm blib/lib/PublicInbox/MsgTime.pm
cp lib/PublicInbox/ParentPipe.pm blib/lib/PublicInbox/ParentPipe.pm
cp lib/PublicInbox/Spawn.pm blib/lib/PublicInbox/Spawn.pm
cp lib/PublicInbox/ViewDiff.pm blib/lib/PublicInbox/ViewDiff.pm
cp lib/PublicInbox/WwwAtomStream.pm blib/lib/PublicInbox/WwwAtomStream.pm
cp lib/PublicInbox/Syscall.pm blib/lib/PublicInbox/Syscall.pm
cp lib/PublicInbox/SearchIdxShard.pm blib/lib/PublicInbox/SearchIdxShard.pm
cp lib/PublicInbox/Unsubscribe.pm blib/lib/PublicInbox/Unsubscribe.pm
cp lib/PublicInbox/TLS.pm blib/lib/PublicInbox/TLS.pm
cp lib/PublicInbox/WatchMaildir.pm blib/lib/PublicInbox/WatchMaildir.pm
cp lib/PublicInbox/Reply.pm blib/lib/PublicInbox/Reply.pm
cp lib/PublicInbox/View.pm blib/lib/PublicInbox/View.pm
cp lib/PublicInbox/SearchIdx.pm blib/lib/PublicInbox/SearchIdx.pm
cp lib/PublicInbox/WwwStream.pm blib/lib/PublicInbox/WwwStream.pm
cp lib/PublicInbox/WwwAttach.pm blib/lib/PublicInbox/WwwAttach.pm
cp lib/PublicInbox/WwwText.pm blib/lib/PublicInbox/WwwText.pm
cp lib/PublicInbox/WwwListing.pm blib/lib/PublicInbox/WwwListing.pm
cp lib/PublicInbox/Xapcmd.pm blib/lib/PublicInbox/Xapcmd.pm
cp lib/PublicInbox/WwwHighlight.pm blib/lib/PublicInbox/WwwHighlight.pm
cp script/public-inbox-compact blib/script/public-inbox-compact
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/public-inbox-compact
cp script/public-inbox-convert blib/script/public-inbox-convert
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/public-inbox-convert
cp script/public-inbox-edit blib/script/public-inbox-edit
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/public-inbox-edit
cp script/public-inbox-httpd blib/script/public-inbox-httpd
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/public-inbox-httpd
cp script/public-inbox-index blib/script/public-inbox-index
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/public-inbox-index
cp script/public-inbox-init blib/script/public-inbox-init
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/public-inbox-init
cp script/public-inbox-learn blib/script/public-inbox-learn
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/public-inbox-learn
cp script/public-inbox-mda blib/script/public-inbox-mda
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/public-inbox-mda
cp script/public-inbox-nntpd blib/script/public-inbox-nntpd
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/public-inbox-nntpd
cp script/public-inbox-purge blib/script/public-inbox-purge
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/public-inbox-purge
cp script/public-inbox-watch blib/script/public-inbox-watch
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/public-inbox-watch
cp script/public-inbox-xcpdb blib/script/public-inbox-xcpdb
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/public-inbox-xcpdb
cp script/public-inbox.cgi blib/script/public-inbox.cgi
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -MExtUtils::MY -e 'MY->fixin(shift)' -- blib/script/public-inbox.cgi
Manifying 4 pod documents
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s 1 Documentation/public-inbox-compact.pod public-inbox-compact.1+ && mv public-inbox-compact.1+ public-inbox-compact.1
  public-inbox-compact.1+
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s 1 Documentation/public-inbox-convert.pod public-inbox-convert.1+ && mv public-inbox-convert.1+ public-inbox-convert.1
  public-inbox-convert.1+
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s 1 Documentation/public-inbox.cgi.pod public-inbox.cgi.1+ && mv public-inbox.cgi.1+ public-inbox.cgi.1
  public-inbox.cgi.1+
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s 1 Documentation/public-inbox-edit.pod public-inbox-edit.1+ && mv public-inbox-edit.1+ public-inbox-edit.1
  public-inbox-edit.1+
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s 1 Documentation/public-inbox-httpd.pod public-inbox-httpd.1+ && mv public-inbox-httpd.1+ public-inbox-httpd.1
  public-inbox-httpd.1+
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s 1 Documentation/public-inbox-index.pod public-inbox-index.1+ && mv public-inbox-index.1+ public-inbox-index.1
  public-inbox-index.1+
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s 1 Documentation/public-inbox-init.pod public-inbox-init.1+ && mv public-inbox-init.1+ public-inbox-init.1
  public-inbox-init.1+
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s 1 Documentation/public-inbox-learn.pod public-inbox-learn.1+ && mv public-inbox-learn.1+ public-inbox-learn.1
  public-inbox-learn.1+
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s 1 Documentation/public-inbox-mda.pod public-inbox-mda.1+ && mv public-inbox-mda.1+ public-inbox-mda.1
  public-inbox-mda.1+
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s 1 Documentation/public-inbox-nntpd.pod public-inbox-nntpd.1+ && mv public-inbox-nntpd.1+ public-inbox-nntpd.1
  public-inbox-nntpd.1+
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s 1 Documentation/public-inbox-purge.pod public-inbox-purge.1+ && mv public-inbox-purge.1+ public-inbox-purge.1
  public-inbox-purge.1+
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s 1 Documentation/public-inbox-watch.pod public-inbox-watch.1+ && mv public-inbox-watch.1+ public-inbox-watch.1
  public-inbox-watch.1+
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s 1 Documentation/public-inbox-xcpdb.pod public-inbox-xcpdb.1+ && mv public-inbox-xcpdb.1+ public-inbox-xcpdb.1
  public-inbox-xcpdb.1+
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s 5 Documentation/public-inbox-config.pod public-inbox-config.5+ && mv public-inbox-config.5+ public-inbox-config.5
  public-inbox-config.5+
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s 5 Documentation/public-inbox-v1-format.pod public-inbox-v1-format.5+ && mv public-inbox-v1-format.5+ public-inbox-v1-format.5
  public-inbox-v1-format.5+
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s 5 Documentation/public-inbox-v2-format.pod public-inbox-v2-format.5+ && mv public-inbox-v2-format.5+ public-inbox-v2-format.5
  public-inbox-v2-format.5+
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s 7 Documentation/public-inbox-overview.pod public-inbox-overview.7+ && mv public-inbox-overview.7+ public-inbox-overview.7
  public-inbox-overview.7+
pod2man -v --stderr -d 1993-10-02 -c 'public-inbox user manual' -r public-inbox.git -s 8 Documentation/public-inbox-daemon.pod public-inbox-daemon.8+ && mv public-inbox-daemon.8+ public-inbox-daemon.8
  public-inbox-daemon.8+
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -I lib ./Documentation/txt2pre <Documentation/design_notes.txt >Documentation/design_notes.html+ && touch -r Documentation/design_notes.txt Documentation/design_notes.html+ && mv Documentation/design_notes.html+ Documentation/design_notes.html
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -I lib ./Documentation/txt2pre <Documentation/design_www.txt >Documentation/design_www.html+ && touch -r Documentation/design_www.txt Documentation/design_www.html+ && mv Documentation/design_www.html+ Documentation/design_www.html
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -I lib ./Documentation/txt2pre <Documentation/dc-dlvr-spam-flow.txt >Documentation/dc-dlvr-spam-flow.html+ && touch -r Documentation/dc-dlvr-spam-flow.txt Documentation/dc-dlvr-spam-flow.html+ && mv Documentation/dc-dlvr-spam-flow.html+ Documentation/dc-dlvr-spam-flow.html
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -I lib ./Documentation/txt2pre <Documentation/hosted.txt >Documentation/hosted.html+ && touch -r Documentation/hosted.txt Documentation/hosted.html+ && mv Documentation/hosted.html+ Documentation/hosted.html
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -I lib ./Documentation/txt2pre <Documentation/marketing.txt >Documentation/marketing.html+ && touch -r Documentation/marketing.txt Documentation/marketing.html+ && mv Documentation/marketing.html+ Documentation/marketing.html
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" Documentation/standards.perl >Documentation/standards.txt+ && touch -r Documentation/standards.perl Documentation/standards.txt+ && mv Documentation/standards.txt+ Documentation/standards.txt
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -I lib ./Documentation/txt2pre <Documentation/standards.txt >Documentation/standards.html+ && touch -r Documentation/standards.txt Documentation/standards.html+ && mv Documentation/standards.html+ Documentation/standards.html
pod2text --stderr Documentation/public-inbox-compact.pod Documentation/public-inbox-compact.txt+ && touch -r Documentation/public-inbox-compact.pod Documentation/public-inbox-compact.txt+ && mv Documentation/public-inbox-compact.txt+ Documentation/public-inbox-compact.txt
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -I lib ./Documentation/txt2pre <Documentation/public-inbox-compact.txt >Documentation/public-inbox-compact.html+ && touch -r Documentation/public-inbox-compact.txt Documentation/public-inbox-compact.html+ && mv Documentation/public-inbox-compact.html+ Documentation/public-inbox-compact.html
pod2text --stderr Documentation/public-inbox-convert.pod Documentation/public-inbox-convert.txt+ && touch -r Documentation/public-inbox-convert.pod Documentation/public-inbox-convert.txt+ && mv Documentation/public-inbox-convert.txt+ Documentation/public-inbox-convert.txt
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -I lib ./Documentation/txt2pre <Documentation/public-inbox-convert.txt >Documentation/public-inbox-convert.html+ && touch -r Documentation/public-inbox-convert.txt Documentation/public-inbox-convert.html+ && mv Documentation/public-inbox-convert.html+ Documentation/public-inbox-convert.html
pod2text --stderr Documentation/public-inbox.cgi.pod Documentation/public-inbox.cgi.txt+ && touch -r Documentation/public-inbox.cgi.pod Documentation/public-inbox.cgi.txt+ && mv Documentation/public-inbox.cgi.txt+ Documentation/public-inbox.cgi.txt
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -I lib ./Documentation/txt2pre <Documentation/public-inbox.cgi.txt >Documentation/public-inbox.cgi.html+ && touch -r Documentation/public-inbox.cgi.txt Documentation/public-inbox.cgi.html+ && mv Documentation/public-inbox.cgi.html+ Documentation/public-inbox.cgi.html
pod2text --stderr Documentation/public-inbox-edit.pod Documentation/public-inbox-edit.txt+ && touch -r Documentation/public-inbox-edit.pod Documentation/public-inbox-edit.txt+ && mv Documentation/public-inbox-edit.txt+ Documentation/public-inbox-edit.txt
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -I lib ./Documentation/txt2pre <Documentation/public-inbox-edit.txt >Documentation/public-inbox-edit.html+ && touch -r Documentation/public-inbox-edit.txt Documentation/public-inbox-edit.html+ && mv Documentation/public-inbox-edit.html+ Documentation/public-inbox-edit.html
pod2text --stderr Documentation/public-inbox-httpd.pod Documentation/public-inbox-httpd.txt+ && touch -r Documentation/public-inbox-httpd.pod Documentation/public-inbox-httpd.txt+ && mv Documentation/public-inbox-httpd.txt+ Documentation/public-inbox-httpd.txt
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -I lib ./Documentation/txt2pre <Documentation/public-inbox-httpd.txt >Documentation/public-inbox-httpd.html+ && touch -r Documentation/public-inbox-httpd.txt Documentation/public-inbox-httpd.html+ && mv Documentation/public-inbox-httpd.html+ Documentation/public-inbox-httpd.html
pod2text --stderr Documentation/public-inbox-index.pod Documentation/public-inbox-index.txt+ && touch -r Documentation/public-inbox-index.pod Documentation/public-inbox-index.txt+ && mv Documentation/public-inbox-index.txt+ Documentation/public-inbox-index.txt
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -I lib ./Documentation/txt2pre <Documentation/public-inbox-index.txt >Documentation/public-inbox-index.html+ && touch -r Documentation/public-inbox-index.txt Documentation/public-inbox-index.html+ && mv Documentation/public-inbox-index.html+ Documentation/public-inbox-index.html
pod2text --stderr Documentation/public-inbox-init.pod Documentation/public-inbox-init.txt+ && touch -r Documentation/public-inbox-init.pod Documentation/public-inbox-init.txt+ && mv Documentation/public-inbox-init.txt+ Documentation/public-inbox-init.txt
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -I lib ./Documentation/txt2pre <Documentation/public-inbox-init.txt >Documentation/public-inbox-init.html+ && touch -r Documentation/public-inbox-init.txt Documentation/public-inbox-init.html+ && mv Documentation/public-inbox-init.html+ Documentation/public-inbox-init.html
pod2text --stderr Documentation/public-inbox-learn.pod Documentation/public-inbox-learn.txt+ && touch -r Documentation/public-inbox-learn.pod Documentation/public-inbox-learn.txt+ && mv Documentation/public-inbox-learn.txt+ Documentation/public-inbox-learn.txt
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -I lib ./Documentation/txt2pre <Documentation/public-inbox-learn.txt >Documentation/public-inbox-learn.html+ && touch -r Documentation/public-inbox-learn.txt Documentation/public-inbox-learn.html+ && mv Documentation/public-inbox-learn.html+ Documentation/public-inbox-learn.html
pod2text --stderr Documentation/public-inbox-mda.pod Documentation/public-inbox-mda.txt+ && touch -r Documentation/public-inbox-mda.pod Documentation/public-inbox-mda.txt+ && mv Documentation/public-inbox-mda.txt+ Documentation/public-inbox-mda.txt
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -I lib ./Documentation/txt2pre <Documentation/public-inbox-mda.txt >Documentation/public-inbox-mda.html+ && touch -r Documentation/public-inbox-mda.txt Documentation/public-inbox-mda.html+ && mv Documentation/public-inbox-mda.html+ Documentation/public-inbox-mda.html
pod2text --stderr Documentation/public-inbox-nntpd.pod Documentation/public-inbox-nntpd.txt+ && touch -r Documentation/public-inbox-nntpd.pod Documentation/public-inbox-nntpd.txt+ && mv Documentation/public-inbox-nntpd.txt+ Documentation/public-inbox-nntpd.txt
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -I lib ./Documentation/txt2pre <Documentation/public-inbox-nntpd.txt >Documentation/public-inbox-nntpd.html+ && touch -r Documentation/public-inbox-nntpd.txt Documentation/public-inbox-nntpd.html+ && mv Documentation/public-inbox-nntpd.html+ Documentation/public-inbox-nntpd.html
pod2text --stderr Documentation/public-inbox-purge.pod Documentation/public-inbox-purge.txt+ && touch -r Documentation/public-inbox-purge.pod Documentation/public-inbox-purge.txt+ && mv Documentation/public-inbox-purge.txt+ Documentation/public-inbox-purge.txt
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -I lib ./Documentation/txt2pre <Documentation/public-inbox-purge.txt >Documentation/public-inbox-purge.html+ && touch -r Documentation/public-inbox-purge.txt Documentation/public-inbox-purge.html+ && mv Documentation/public-inbox-purge.html+ Documentation/public-inbox-purge.html
pod2text --stderr Documentation/public-inbox-watch.pod Documentation/public-inbox-watch.txt+ && touch -r Documentation/public-inbox-watch.pod Documentation/public-inbox-watch.txt+ && mv Documentation/public-inbox-watch.txt+ Documentation/public-inbox-watch.txt
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -I lib ./Documentation/txt2pre <Documentation/public-inbox-watch.txt >Documentation/public-inbox-watch.html+ && touch -r Documentation/public-inbox-watch.txt Documentation/public-inbox-watch.html+ && mv Documentation/public-inbox-watch.html+ Documentation/public-inbox-watch.html
pod2text --stderr Documentation/public-inbox-xcpdb.pod Documentation/public-inbox-xcpdb.txt+ && touch -r Documentation/public-inbox-xcpdb.pod Documentation/public-inbox-xcpdb.txt+ && mv Documentation/public-inbox-xcpdb.txt+ Documentation/public-inbox-xcpdb.txt
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -I lib ./Documentation/txt2pre <Documentation/public-inbox-xcpdb.txt >Documentation/public-inbox-xcpdb.html+ && touch -r Documentation/public-inbox-xcpdb.txt Documentation/public-inbox-xcpdb.html+ && mv Documentation/public-inbox-xcpdb.html+ Documentation/public-inbox-xcpdb.html
pod2text --stderr Documentation/public-inbox-config.pod Documentation/public-inbox-config.txt+ && touch -r Documentation/public-inbox-config.pod Documentation/public-inbox-config.txt+ && mv Documentation/public-inbox-config.txt+ Documentation/public-inbox-config.txt
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -I lib ./Documentation/txt2pre <Documentation/public-inbox-config.txt >Documentation/public-inbox-config.html+ && touch -r Documentation/public-inbox-config.txt Documentation/public-inbox-config.html+ && mv Documentation/public-inbox-config.html+ Documentation/public-inbox-config.html
pod2text --stderr Documentation/public-inbox-v1-format.pod Documentation/public-inbox-v1-format.txt+ && touch -r Documentation/public-inbox-v1-format.pod Documentation/public-inbox-v1-format.txt+ && mv Documentation/public-inbox-v1-format.txt+ Documentation/public-inbox-v1-format.txt
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -I lib ./Documentation/txt2pre <Documentation/public-inbox-v1-format.txt >Documentation/public-inbox-v1-format.html+ && touch -r Documentation/public-inbox-v1-format.txt Documentation/public-inbox-v1-format.html+ && mv Documentation/public-inbox-v1-format.html+ Documentation/public-inbox-v1-format.html
pod2text --stderr Documentation/public-inbox-v2-format.pod Documentation/public-inbox-v2-format.txt+ && touch -r Documentation/public-inbox-v2-format.pod Documentation/public-inbox-v2-format.txt+ && mv Documentation/public-inbox-v2-format.txt+ Documentation/public-inbox-v2-format.txt
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -I lib ./Documentation/txt2pre <Documentation/public-inbox-v2-format.txt >Documentation/public-inbox-v2-format.html+ && touch -r Documentation/public-inbox-v2-format.txt Documentation/public-inbox-v2-format.html+ && mv Documentation/public-inbox-v2-format.html+ Documentation/public-inbox-v2-format.html
pod2text --stderr Documentation/public-inbox-overview.pod Documentation/public-inbox-overview.txt+ && touch -r Documentation/public-inbox-overview.pod Documentation/public-inbox-overview.txt+ && mv Documentation/public-inbox-overview.txt+ Documentation/public-inbox-overview.txt
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -I lib ./Documentation/txt2pre <Documentation/public-inbox-overview.txt >Documentation/public-inbox-overview.html+ && touch -r Documentation/public-inbox-overview.txt Documentation/public-inbox-overview.html+ && mv Documentation/public-inbox-overview.html+ Documentation/public-inbox-overview.html
pod2text --stderr Documentation/public-inbox-daemon.pod Documentation/public-inbox-daemon.txt+ && touch -r Documentation/public-inbox-daemon.pod Documentation/public-inbox-daemon.txt+ && mv Documentation/public-inbox-daemon.txt+ Documentation/public-inbox-daemon.txt
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -I lib ./Documentation/txt2pre <Documentation/public-inbox-daemon.txt >Documentation/public-inbox-daemon.html+ && touch -r Documentation/public-inbox-daemon.txt Documentation/public-inbox-daemon.html+ && mv Documentation/public-inbox-daemon.html+ Documentation/public-inbox-daemon.html
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -I lib ./Documentation/txt2pre <INSTALL >INSTALL.html+ && touch -r INSTALL INSTALL.html+ && mv INSTALL.html+ INSTALL.html
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -I lib ./Documentation/txt2pre <README >README.html+ && touch -r README README.html+ && mv README.html+ README.html
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -I lib ./Documentation/txt2pre <COPYING >COPYING.html+ && touch -r COPYING COPYING.html+ && mv COPYING.html+ COPYING.html
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -I lib ./Documentation/txt2pre <TODO >TODO.html+ && touch -r TODO TODO.html+ && mv TODO.html+ TODO.html
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -I lib ./Documentation/txt2pre <HACKING >HACKING.html+ && touch -r HACKING HACKING.html+ && mv HACKING.html+ HACKING.html
"/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" -I lib -w Documentation/mknews.perl NEWS.html v1.2.0 v1.1.0-pre1 v1.0.0
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
server sha256$af45fd5fb90530373770553408a249a6c66a7ef4b9abfa6cda2147587d83502f
server2 sha256$fe5367115711c0002b57318dbc756a7b7a4bba13d5f23ddd9934842ecefcd6c5
server-ecc sha256$d6a97dc7bef8c3684fa2f7fa8db50ad9281b4164504862e9045ba504cd68fd51
client sha256$3ab610ad710c29e49c4839306ed677f9d844bfcf1873399774eeac21b61b8ac8
+ openssl x509 -in server-cert.pem -out server-cert.der -outform der
+ openssl rsa -in server-key.pem -out server-key.der -outform der
writing RSA key
+ openssl rsa -in server-key.pem -out server-key.enc -passout pass:bluebell
writing RSA key
+ openssl rsa -in client-key.pem -out client-key.enc -passout pass:opossum
writing RSA key
+ openssl pkcs12 -export -in server-cert.pem -inkey server-key.pem -out server.p12 -passout pass:
+ openssl pkcs12 -export -in server-cert.pem -inkey server-key.pem -out server_enc.p12 -passout pass:bluebell
check flags: SHELL=/nix/store/516z50fm1jbpcl32qnzy7kynrh0vl22w-bash-4.4-p23/bin/bash VERBOSE=y test
fatal: not a git repository (or any parent up to mount point /)
Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
fatal: not a git repository (or any parent up to mount point /)
Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
PERL_DL_NONLAZY=1 "/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/hl_mod.t t/msgtime.t t/nntp.t t/xcpdb-reshard.t t/watch_maildir_v2.t t/watch_maildir.t t/watch_filter_rubylang.t t/view.t t/v2reindex.t t/v2mirror.t t/v2mda.t t/v2-add-remove-add.t t/v1reindex.t t/v1-add-remove-add.t t/time.t t/thread-cycle.t t/spawn.t t/spamcheck_spamc.t t/solver_git.t t/search-thr-index.t t/reply.t t/replace.t t/qspawn.t t/purge.t t/psgi_v2.t t/psgi_text.t t/psgi_search.t t/psgi_scan_all.t t/psgi_multipart_not.t t/psgi_mount.t t/psgi_bad_mids.t t/psgi_attach.t t/precheck.t t/plack.t t/perf-threading.t t/perf-nntpd.t t/perf-msgview.t t/over.t t/nulsubject.t t/nntpd.t t/nntpd-validate.t t/nntpd-tls.t t/msgmap.t t/msg_iter.t t/mime.t t/mid.t t/mda_filter_rubylang.t t/mda.t t/linkify.t t/init.t t/indexlevels-mirror.t t/indexlevels-mirror-v1.t t/inbox.t t/import.t t/hval.t t/httpd.t t/httpd-unix.t t/httpd-https.t t/httpd-corner.t t/html_index.t t/git.t t/git-http-backend.t t/filter_vger.t t/filter_subjecttag.t t/filter_rubylang.t t/filter_mirror.t t/filter_base.t t/feed.t t/emergency.t t/edit.t t/ds-poll.t t/ds-leak.t t/content_id.t t/config_limiter.t t/config.t t/cgi.t t/altid_v2.t t/altid.t t/admin.t t/address.t
t/address.t ................ 
t/address.t ................ 1/? 
                                  
t/address.t ................ ok
t/admin.t .................. 
t/admin.t .................. 1/? 
t/admin.t .................. 18/? 
                                   
t/admin.t .................. ok
t/altid.t .................. 
t/altid.t .................. 1/? 
                                   
t/altid.t .................. ok
t/altid_v2.t ............... 
t/altid_v2.t ............... 1/? 
                                  
t/altid_v2.t ............... ok
t/cgi.t .................... 
t/cgi.t .................... 1/? 
t/cgi.t .................... 12/? 
t/cgi.t .................... 14/? 
                                   
t/cgi.t .................... ok
t/config.t ................. 
t/config.t ................. 1/? 
                                   
t/config.t ................. ok
t/config_limiter.t ......... 
t/config_limiter.t ......... 1/? 
                                   
t/config_limiter.t ......... ok
t/content_id.t ............. 
t/content_id.t ............. 1/? 
                                  
t/content_id.t ............. ok
t/ds-leak.t ................ 
t/ds-leak.t ................ 1/? 
                                  
t/ds-leak.t ................ ok
t/ds-poll.t ................ 
t/ds-poll.t ................ 1/? 
                                   
t/ds-poll.t ................ ok
t/edit.t ................... 
t/edit.t ................... 1/? 
t/edit.t ................... 2/? 
t/edit.t ................... 8/? 
t/edit.t ................... 19/? 
t/edit.t ................... 24/? 
t/edit.t ................... 27/? 
t/edit.t ................... 32/? 
t/edit.t ................... 36/? 
t/edit.t ................... 41/? 
                                   
t/edit.t ................... ok
t/emergency.t .............. 
t/emergency.t .............. 1/? 
                                   
t/emergency.t .............. ok
t/feed.t ................... 
t/feed.t ................... 1/? 
                                   
t/feed.t ................... ok
t/filter_base.t ............ 
t/filter_base.t ............ 1/? Invalid Content-Type 'subtype' parameter at t/filter_base.t line 25.
# Tests were run but no plan was declared and done_testing() was not seen.
# Looks like your test exited with 2 just after 6.

                                  
t/filter_base.t ............ Dubious, test returned 2 (wstat 512, 0x200)
All 6 subtests passed 
t/filter_mirror.t .......... 
t/filter_mirror.t .......... 1/? Invalid Content-Type 'subtype' parameter at t/filter_mirror.t line 13.
# Tests were run but no plan was declared and done_testing() was not seen.
# Looks like your test exited with 2 just after 2.

                                  
t/filter_mirror.t .......... Dubious, test returned 2 (wstat 512, 0x200)
All 2 subtests passed 
t/filter_rubylang.t ........ 
t/filter_rubylang.t ........ 1/? 
                                  
t/filter_rubylang.t ........ ok
t/filter_subjecttag.t ...... 
t/filter_subjecttag.t ...... 1/? 
                                  
t/filter_subjecttag.t ...... ok
t/filter_vger.t ............ 
t/filter_vger.t ............ 1/? 
                                  
t/filter_vger.t ............ ok
t/git-http-backend.t ....... 
                                  
t/git-http-backend.t ....... skipped: GIANT_GIT_DIR not defined
t/git.t .................... 
t/git.t .................... 1/? 
                                   
t/git.t .................... ok
t/hl_mod.t ................. 
t/hl_mod.t ................. 1/? 
                                   
t/hl_mod.t ................. ok
t/html_index.t ............. 
t/html_index.t ............. 1/? 
                                  
t/html_index.t ............. ok
t/httpd-corner.t ........... 
t/httpd-corner.t ........... 1/? 
t/httpd-corner.t ........... 6/? 
t/httpd-corner.t ........... 82/? 
t/httpd-corner.t ........... 94/? 
                                    
t/httpd-corner.t ........... ok
t/httpd-https.t ............ 
t/httpd-https.t ............ 1/? 
                                   
t/httpd-https.t ............ ok
t/httpd-unix.t ............. 
t/httpd-unix.t ............. 1/? 
t/httpd-unix.t ............. 4/? 
                                   
t/httpd-unix.t ............. ok
t/httpd.t .................. 
t/httpd.t .................. 1/? 
t/httpd.t .................. 4/? 
                                   
t/httpd.t .................. ok
t/hval.t ................... 
t/hval.t ................... 1/? 
                                   
t/hval.t ................... ok
t/import.t ................. 
t/import.t ................. 1/? 
                                   
t/import.t ................. ok
t/inbox.t .................. 
t/inbox.t .................. 1/? 
                                  
t/inbox.t .................. ok
t/indexlevels-mirror-v1.t .. 
t/indexlevels-mirror-v1.t .. 1/? 
t/indexlevels-mirror-v1.t .. 2/? 
t/indexlevels-mirror-v1.t .. 11/? 
t/indexlevels-mirror-v1.t .. 15/? 
t/indexlevels-mirror-v1.t .. 30/? 
t/indexlevels-mirror-v1.t .. 39/? 
t/indexlevels-mirror-v1.t .. 45/? 
t/indexlevels-mirror-v1.t .. 55/? 
t/indexlevels-mirror-v1.t .. 67/? 
t/indexlevels-mirror-v1.t .. 72/? 
t/indexlevels-mirror-v1.t .. 77/? 
t/indexlevels-mirror-v1.t .. 85/? 
t/indexlevels-mirror-v1.t .. 96/? 
                                    
t/indexlevels-mirror-v1.t .. ok
t/indexlevels-mirror.t ..... 
t/indexlevels-mirror.t ..... 1/? 
t/indexlevels-mirror.t ..... 2/? 
t/indexlevels-mirror.t ..... 7/? 
t/indexlevels-mirror.t ..... 15/? 
t/indexlevels-mirror.t ..... 31/? 
t/indexlevels-mirror.t ..... 40/? 
t/indexlevels-mirror.t ..... 41/? 
t/indexlevels-mirror.t ..... 49/? 
t/indexlevels-mirror.t ..... 56/? 
t/indexlevels-mirror.t ..... 68/? 
t/indexlevels-mirror.t ..... 77/? 
t/indexlevels-mirror.t ..... 81/? 
t/indexlevels-mirror.t ..... 86/? 
t/indexlevels-mirror.t ..... 97/? 
                                    
t/indexlevels-mirror.t ..... ok
t/init.t ................... 
t/init.t ................... 1/? 
t/init.t ................... 4/? 
t/init.t ................... 9/? 
t/init.t ................... 16/? 
t/init.t ................... 20/? 
t/init.t ................... 24/? 
t/init.t ................... 28/? 
                                   
t/init.t ................... ok
t/linkify.t ................ 
t/linkify.t ................ 1/? 
                                   
t/linkify.t ................ ok
t/mda.t .................... 
t/mda.t .................... 1/? 
t/mda.t .................... 9/? 
t/mda.t .................... 16/? 
t/mda.t .................... 25/? 
t/mda.t .................... 31/? 
t/mda.t .................... 32/? 
t/mda.t .................... 34/? Invalid Content-Type 'subtype' parameter at t/mda.t line 231.
# Tests were run but no plan was declared and done_testing() was not seen.
# Looks like your test exited with 255 just after 36.

                                   
t/mda.t .................... Dubious, test returned 255 (wstat 65280, 0xff00)
All 36 subtests passed 
t/mda_filter_rubylang.t .... 
t/mda_filter_rubylang.t .... 1/? 
t/mda_filter_rubylang.t .... 4/? 
t/mda_filter_rubylang.t .... 7/? 
t/mda_filter_rubylang.t .... 14/? 
t/mda_filter_rubylang.t .... 18/? 
t/mda_filter_rubylang.t .... 19/? 
                                   
t/mda_filter_rubylang.t .... ok
t/mid.t .................... 
t/mid.t .................... 1/? 
                                   
t/mid.t .................... ok
t/mime.t ................... 
t/mime.t ................... 1/? 
                                  
t/mime.t ................... ok
t/msg_iter.t ............... 
t/msg_iter.t ............... 1/? 
                                  
t/msg_iter.t ............... ok
t/msgmap.t ................. 
t/msgmap.t ................. 1/? 
                                   
t/msgmap.t ................. ok
t/msgtime.t ................ 
t/msgtime.t ................ 1/? 
                                    
t/msgtime.t ................ ok
t/nntp.t ................... 
t/nntp.t ................... 1/? 
                                   
t/nntp.t ................... ok
t/nntpd-tls.t .............. 
t/nntpd-tls.t .............. 1/? 
t/nntpd-tls.t .............. 4/? 
                                   
t/nntpd-tls.t .............. ok
t/nntpd-validate.t ......... 
                                  
t/nntpd-validate.t ......... skipped: GIANT_INBOX_DIR not defined for t/nntpd-validate.t
t/nntpd.t .................. 
t/nntpd.t .................. 1/? 
t/nntpd.t .................. 6/? 
                                    
t/nntpd.t .................. ok
t/nulsubject.t ............. 
t/nulsubject.t ............. 1/? 
                                  
t/nulsubject.t ............. ok
t/over.t ................... 
t/over.t ................... 1/? 
                                   
t/over.t ................... ok
t/perf-msgview.t ........... 
                                  
t/perf-msgview.t ........... skipped: GIANT_PI_DIR not defined for t/perf-msgview.t
t/perf-nntpd.t ............. 
                                  
t/perf-nntpd.t ............. skipped: GIANT_PI_DIR not defined for t/perf-nntpd.t
t/perf-threading.t ......... 
                                  
t/perf-threading.t ......... skipped: GIANT_PI_DIR not defined for t/perf-threading.t
t/plack.t .................. 
t/plack.t .................. 1/? 
                                   
t/plack.t .................. ok
t/precheck.t ............... 
t/precheck.t ............... 1/? 
                                   
t/precheck.t ............... ok
t/psgi_attach.t ............ 
t/psgi_attach.t ............ 1/? 
                                   
t/psgi_attach.t ............ ok
t/psgi_bad_mids.t .......... 
t/psgi_bad_mids.t .......... 1/? 
t/psgi_bad_mids.t .......... 13/? 
                                   
t/psgi_bad_mids.t .......... ok
t/psgi_mount.t ............. 
t/psgi_mount.t ............. 1/? 
                                   
t/psgi_mount.t ............. ok
t/psgi_multipart_not.t ..... 
t/psgi_multipart_not.t ..... 1/? 
                                   
t/psgi_multipart_not.t ..... ok
t/psgi_scan_all.t .......... 
t/psgi_scan_all.t .......... 1/? 
t/psgi_scan_all.t .......... 9/? 
                                   
t/psgi_scan_all.t .......... ok
t/psgi_search.t ............ 
t/psgi_search.t ............ 1/? 
                                   
t/psgi_search.t ............ ok
t/psgi_text.t .............. 
t/psgi_text.t .............. 1/? 
t/psgi_text.t .............. 6/? 
                                  
t/psgi_text.t .............. ok
t/psgi_v2.t ................ 
t/psgi_v2.t ................ 1/? 
t/psgi_v2.t ................ 18/? 
                                   
t/psgi_v2.t ................ ok
t/purge.t .................. 
t/purge.t .................. 1/? 
t/purge.t .................. 3/? 
t/purge.t .................. 6/? 
t/purge.t .................. 12/? 
                                   
t/purge.t .................. ok
t/qspawn.t ................. 
t/qspawn.t ................. 1/? 
t/qspawn.t ................. 9/? 
t/qspawn.t ................. 15/? 
                                   
t/qspawn.t ................. ok
t/replace.t ................ # v2 basic replace

t/replace.t ................ 1/? # v2 basic replace
# v2 basic replace
# v2 basic replace
# v2 medium replace

t/replace.t ................ 128/? # v2 medium replace
# v2 medium replace
# v2 medium replace

                                    
t/replace.t ................ ok
t/reply.t .................. 
t/reply.t .................. 1/? 
                                   
t/reply.t .................. ok
t/search-thr-index.t ....... 
t/search-thr-index.t ....... 1/? 
                                   
t/search-thr-index.t ....... ok
t/solver_git.t ............. 
                                  
t/solver_git.t ............. skipped: t/solver_git.t must be run from a git working tree
t/spamcheck_spamc.t ........ 
t/spamcheck_spamc.t ........ 1/? 
                                   
t/spamcheck_spamc.t ........ ok
t/spawn.t .................. 
t/spawn.t .................. 1/? 
t/spawn.t .................. 24/? 
                                   
t/spawn.t .................. ok
t/thread-cycle.t ........... 
t/thread-cycle.t ........... 1/? 
                                  
t/thread-cycle.t ........... ok
t/time.t ................... 
t/time.t ................... 1/? 
                                  
t/time.t ................... ok
t/v1-add-remove-add.t ...... 
t/v1-add-remove-add.t ...... 1/? 
                                  
t/v1-add-remove-add.t ...... ok
t/v1reindex.t .............. 
t/v1reindex.t .............. 1/? 
t/v1reindex.t .............. 38/? 
                                    
t/v1reindex.t .............. ok
t/v2-add-remove-add.t ...... 
t/v2-add-remove-add.t ...... 1/? 
t/v2-add-remove-add.t ...... 2/? 
                                  
t/v2-add-remove-add.t ...... ok
t/v2mda.t .................. 
t/v2mda.t .................. 1/? 
t/v2mda.t .................. 4/? 
t/v2mda.t .................. 13/? 
t/v2mda.t .................. 22/? 
                                   
t/v2mda.t .................. ok
t/v2mirror.t ............... 
t/v2mirror.t ............... 1/? 
t/v2mirror.t ............... 16/? 
t/v2mirror.t ............... 22/? 
t/v2mirror.t ............... 35/? 
t/v2mirror.t ............... 46/? 
t/v2mirror.t ............... 72/? 
                                   
t/v2mirror.t ............... ok
t/v2reindex.t .............. 
t/v2reindex.t .............. 1/? 
t/v2reindex.t .............. 16/? 
t/v2reindex.t .............. 65/? 
t/v2reindex.t .............. 111/? 
                                    
t/v2reindex.t .............. ok
t/view.t ................... 
t/view.t ................... 1/? 
                                   
t/view.t ................... ok
t/watch_filter_rubylang.t .. 
t/watch_filter_rubylang.t .. 1/? 
t/watch_filter_rubylang.t .. 3/? 
t/watch_filter_rubylang.t .. 5/? 
t/watch_filter_rubylang.t .. 45/? 
t/watch_filter_rubylang.t .. 79/? 
                                   
t/watch_filter_rubylang.t .. ok
t/watch_maildir.t .......... 
t/watch_maildir.t .......... 1/? 
                                   
t/watch_maildir.t .......... ok
t/watch_maildir_v2.t ....... 
t/watch_maildir_v2.t ....... 1/? 
t/watch_maildir_v2.t ....... 25/? 
                                   
t/watch_maildir_v2.t ....... ok
t/xcpdb-reshard.t .......... 
t/xcpdb-reshard.t .......... 1/? 
t/xcpdb-reshard.t .......... 14/? 
t/xcpdb-reshard.t .......... 45/? 
t/xcpdb-reshard.t .......... 105/? 
t/xcpdb-reshard.t .......... 135/? 
                                    
t/xcpdb-reshard.t .......... ok

Test Summary Report
-------------------
t/filter_base.t          (Wstat: 512 Tests: 6 Failed: 0)
  Non-zero exit status: 2
  Parse errors: No plan found in TAP output
t/filter_mirror.t        (Wstat: 512 Tests: 2 Failed: 0)
  Non-zero exit status: 2
  Parse errors: No plan found in TAP output
t/mda.t                  (Wstat: 65280 Tests: 36 Failed: 0)
  Non-zero exit status: 255
  Parse errors: No plan found in TAP output
Files=80, Tests=2705, 120 wallclock secs ( 0.70 usr  0.15 sys + 63.59 cusr 51.33 csys = 115.77 CPU)
Result: FAIL
Failed 3/80 test programs. 0/2705 subtests failed.
make: *** [Makefile:1057: test_dynamic] Error 255
```
