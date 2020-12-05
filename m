From: "cirno-999" <cirno-999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [KDE] KIO/KApplicationTrader never seems to remember default?
Date: Sat, 05 Dec 2020 10:05:31 +0000
Message-ID: <104932.c739155899@nixpkgs.nixlore.dev>
In-Reply-To: <104932@nixpkgs.nixlore.dev>
References: <104932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104932#issuecomment-739155899
X-GitHub-Login: cirno-999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you are inclined to debug this further, you should check if that MIME type `text/.rpy` actually is defined on your system. (It's not defined on mine, for example.) There would be an entry in `/run/current-system/sw/share/mime` for it.

No, and I can't create it through KDE settings (attachement.) - and it creates a position for .rpy, but does not remember the default editor
![image](https://user-images.githubusercontent.com/73712874/101239651-9d57f800-36e9-11eb-8736-62530b9de8cd.png)

```
[cirno@berlin:~]$ ls /run/current-system/sw/share/mime/text
cache-manifest.xml                  x-iptables.xml
calendar.xml                        x-java.xml
css.xml                             x-katefilelist.xml
csv-schema.xml                      x-ldif.xml
csv.xml                             x-lilypond.xml
enriched.xml                        x-literate-haskell.xml
htmlh.xml                           x-log.xml
html.xml                            x-lua.xml
markdown.xml                        x-makefile.xml
plain.xml                           x-matlab.xml
rfc822-headers.xml                  x-maven+xml.xml
richtext.xml                        xmcd.xml
rust.xml                            x-meson.xml
sgml.xml                            x-microdvd.xml
spreadsheet.xml                     x-moc.xml
tab-separated-values.xml            x-modelica.xml
troff.xml                           x-mof.xml
turtle.xml                          x-mpsub.xml
vcard.xml                           x-mrml.xml
vnd.abc.xml                         x-ms-regedit.xml
vnd.graphviz.xml                    x-mup.xml
vnd.kde.kcrash-report.xml           x-nfo.xml
vnd.qt.linguist.xml                 x-objcsrc.xml
vnd.rn-realtext.xml                 x-ocaml.xml
vnd.senx.warpscript.xml             x-ocl.xml
vnd.sun.j2me.app-descriptor.xml     x-ooc.xml
vnd.wap.wmlscript.xml               x-opencl-src.xml
vnd.wap.wml.xml                     x-opml+xml.xml
vtt.xml                             x-pascal.xml
x-adasrc.xml                        x-patch.xml
x-authors.xml                       x-python3.xml
x-bibtex.xml                        x-python.xml
x-changelog.xml                     x-qml.xml
x-c++hdr.xml                        x-readme.xml
x-chdr.xml                          x-reject.xml
x-cmake.xml                         x-rpm-spec.xml
x-cobol.xml                         x-rst.xml
x-copying.xml                       x-sass.xml
x-credits.xml                       x-scala.xml
x-csharp.xml                        x-scheme.xml
x-c++src.xml                        x-scons.xml
x-csrc.xml                          x-scss.xml
x-dbus-service.xml                  x-setext.xml
x-dcl.xml                           x-ssa.xml
x-dsl.xml                           x-subviewer.xml
x-dsrc.xml                          x-svhdr.xml
x-eiffel.xml                        x-svsrc.xml
x-emacs-lisp.xml                    x-systemd-unit.xml
x-erlang.xml                        x-tcl.xml
x-fortran.xml                       x-texinfo.xml
x.gcode.xml                         x-tex.xml
x-genie.xml                         x-troff-me.xml
x-gettext-translation-template.xml  x-troff-mm.xml
x-gettext-translation.xml           x-troff-ms.xml
x-gherkin.xml                       x-twig.xml
x-google-video-pointer.xml          x-txt2tags.xml
x-go.xml                            x-uil.xml
x-gradle.xml                        x-uri.xml
x-groovy.xml                        x-uuencode.xml
x-haskell.xml                       x-vala.xml
x-hex.xml                           x-verilog.xml
x-idl.xml                           x-vhdl.xml
x-imelody.xml                       x-xmi.xml
x-install.xml                       x-xslfo.xml
```
Is there a recommended way to create one?
