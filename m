From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: support cross-compilation
Date: Thu, 28 Apr 2022 21:55:41 +0000
Message-ID: <148618.c1112689677@nixpkgs.nixlore.dev>
In-Reply-To: <148618@nixpkgs.nixlore.dev>
References: <148618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148618#issuecomment-1112689677
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything builds now except gtk3 itself

```
[43/1189] Generating demos/icon-browser/iconbrowser_resources_c with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[44/1189] Generating demos/icon-browser/iconbrowser_resources_h with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[45/1189] Generating demos/widget-factory/widgetfactory_resources_h with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[46/1189] Generating demos/gtk-demo/gtkdemo_resources_c with a custom command
FAILED: demos/gtk-demo/gtkdemo_resources.c 
/nix/store/9z1jyg7z3sp9gp7b78asc1l0lkl0q6cj-glib-2.72.1-dev/bin/glib-compile-resources ../demos/gtk-demo/demo.gresource.xml --sourcedir ../demos/gtk-demo/. --sourcedir ../demos/gtk-demo --internal --generate --target demos/gtk-demo/gtkdemo_resources.c --dependency-file demos/gtk-demo/gtkdemo_resources.c.d
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH

(glib-compile-resources:2637110): GLib-GIO-CRITICAL **: 21:54:21.509: g_subprocess_wait: assertion 'G_IS_SUBPROCESS (subprocess)' failed

(glib-compile-resources:2637110): GLib-GObject-CRITICAL **: 21:54:21.509: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
../demos/gtk-demo/demo.gresource.xml: Failed to close file descriptor for child process (Operation not permitted).
[47/1189] Generating demos/gtk-demo/gtkdemo_resources_h with a custom command
FAILED: demos/gtk-demo/gtkdemo_resources.h 
/nix/store/9z1jyg7z3sp9gp7b78asc1l0lkl0q6cj-glib-2.72.1-dev/bin/glib-compile-resources ../demos/gtk-demo/demo.gresource.xml --sourcedir ../demos/gtk-demo/. --sourcedir ../demos/gtk-demo --internal --generate --target demos/gtk-demo/gtkdemo_resources.h
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH

(glib-compile-resources:2637111): GLib-GIO-CRITICAL **: 21:54:21.511: g_subprocess_wait: assertion 'G_IS_SUBPROCESS (subprocess)' failed

(glib-compile-resources:2637111): GLib-GObject-CRITICAL **: 21:54:21.511: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
../demos/gtk-demo/demo.gresource.xml: Failed to close file descriptor for child process (Operation not permitted).
[48/1189] Generating examples/application2/exampleapp2 resources_c with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[49/1189] Generating examples/application5/gsettings-compile-examples_application5 with a custom command
[50/1189] Generating examples/application6/gsettings-compile-examples_application6 with a custom command
[51/1189] Generating examples/application6/exampleapp6 resources_c with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[52/1189] Generating examples/application8/gsettings-compile-examples_application8 with a custom command
[53/1189] Generating examples/application2/exampleapp2 resources_h with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[54/1189] Generating examples/application6/exampleapp6 resources_h with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[55/1189] Generating examples/application7/exampleapp7 resources_c with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[56/1189] Generating examples/application8/exampleapp8 resources_c with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[57/1189] Generating examples/application3/exampleapp3 resources_c with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[58/1189] Generating examples/application3/exampleapp3 resources_h with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[59/1189] Generating examples/application10/exampleapp10 resources_h with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[60/1189] Generating examples/application5/exampleapp5 resources_c with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[61/1189] Generating examples/bp/bloatpad resources_h with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[62/1189] Generating examples/application4/exampleapp4 resources_h with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[63/1189] Generating examples/application5/exampleapp5 resources_h with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[64/1189] Generating examples/application9/gsettings-compile-examples_application9 with a custom command
[65/1189] Generating examples/application10/gsettings-compile-examples_application10 with a custom command
[66/1189] Generating examples/bp/bloatpad resources_c with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[67/1189] Generating examples/application4/exampleapp4 resources_c with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[68/1189] Generating examples/application8/exampleapp8 resources_h with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[69/1189] Generating po/ast/LC_MESSAGES/gtk30-ast.mo with a custom command
[70/1189] Generating examples/application7/exampleapp7 resources_h with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[71/1189] Generating examples/application9/exampleapp9 resources_h with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[72/1189] Generating examples/application9/exampleapp9 resources_c with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[73/1189] Generating po/az_IR/LC_MESSAGES/gtk30-az_IR.mo with a custom command
[74/1189] Generating examples/application10/exampleapp10 resources_c with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[75/1189] Generating po/ang/LC_MESSAGES/gtk30-ang.mo with a custom command
[76/1189] Generating po/en/LC_MESSAGES/gtk30-en.mo with a custom command
[77/1189] Generating po/az/LC_MESSAGES/gtk30-az.mo with a custom command
[78/1189] Generating po/bg/LC_MESSAGES/gtk30-bg.mo with a custom command
[79/1189] Generating po/en_CA/LC_MESSAGES/gtk30-en_CA.mo with a custom command
[80/1189] Generating po/be@latin/LC_MESSAGES/gtk30-be@latin.mo with a custom command
[81/1189] Generating gdk/broadway/clienthtml.h with a custom command
[82/1189] Generating po/ca@valencia/LC_MESSAGES/gtk30-ca@valencia.mo with a custom command
[83/1189] Generating po/ar/LC_MESSAGES/gtk30-ar.mo with a custom command
[84/1189] Generating demos/gtk-demo/gtk3 demo header with a custom command
[85/1189] Generating po/dz/LC_MESSAGES/gtk30-dz.mo with a custom command
[86/1189] Generating po/am/LC_MESSAGES/gtk30-am.mo with a custom command
[87/1189] Generating po/as/LC_MESSAGES/gtk30-as.mo with a custom command
[88/1189] Generating po/bs/LC_MESSAGES/gtk30-bs.mo with a custom command
[89/1189] Generating po/crh/LC_MESSAGES/gtk30-crh.mo with a custom command
[90/1189] Generating po/an/LC_MESSAGES/gtk30-an.mo with a custom command
[91/1189] Generating gdk/gdkmarshalers_c with a custom command
INFO: Reading ../gdk/gdkmarshalers.list...
[92/1189] Generating po/bn_IN/LC_MESSAGES/gtk30-bn_IN.mo with a custom command
[93/1189] Generating po/br/LC_MESSAGES/gtk30-br.mo with a custom command
[94/1189] Generating po/bn/LC_MESSAGES/gtk30-bn.mo with a custom command
[95/1189] Generating gdk/gdkmarshalers_h with a custom command
INFO: Reading ../gdk/gdkmarshalers.list...
[96/1189] Generating po/cy/LC_MESSAGES/gtk30-cy.mo with a custom command
[97/1189] Generating gtk/gtkmarshalers_h with a custom command
INFO: Reading ../gtk/gtkmarshalers.list...
[98/1189] Generating po/ckb/LC_MESSAGES/gtk30-ckb.mo with a custom command
[99/1189] Generating po/de/LC_MESSAGES/gtk30-de.mo with a custom command
[100/1189] Generating po/af/LC_MESSAGES/gtk30-af.mo with a custom command
[101/1189] Generating po/be/LC_MESSAGES/gtk30-be.mo with a custom command
[102/1189] Generating po/ca/LC_MESSAGES/gtk30-ca.mo with a custom command
[103/1189] Generating po/cs/LC_MESSAGES/gtk30-cs.mo with a custom command
[104/1189] Generating po/da/LC_MESSAGES/gtk30-da.mo with a custom command
[105/1189] Generating demos/widget-factory/widgetfactory_resources_c with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[106/1189] Generating po/el/LC_MESSAGES/gtk30-el.mo with a custom command
[107/1189] Generating gtk/gtkmarshalers_c with a custom command
INFO: Reading ../gtk/gtkmarshalers.list...
[108/1189] Generating gtk/gtkdbusgenerated.c with a custom command
[109/1189] Generating gtk/gtkdbusgenerated.h with a custom command
[110/1189] Generating gdk/broadway/broadwayjs.h with a custom command
[111/1189] Generating gtk/theme/Adwaita/Adwaita with a custom command
[112/1189] Generating gtk/theme/Adwaita/Adwaita-dark with a custom command
[113/1189] Generating gtk/theme/HighContrast/HighContrast with a custom command
[114/1189] Generating gtk/theme/HighContrast/HighContrast-inverse with a custom command
[115/1189] Generating gtk/gtkprivatetypebuiltins.h with a custom command (wrapped by meson to capture output)
[116/1189] Generating gdk/gdkenumtypes.h with a custom command (wrapped by meson to capture output)
[117/1189] Generating gtk/gtktypebuiltins.h with a custom command (wrapped by meson to capture output)
ninja: build stopped: subcommand failed.
builder for '/nix/store/600r4z4bkw94xcxkhcv6gg0fh5nxdv21-gtk+3-aarch64-unknown-linux-gnu-3.24.33.drv' failed with exit code 1
```
