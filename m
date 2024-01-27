From: "sigmonsays" <sigmonsays@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape crashes when I save or open a file
Date: Sat, 27 Jan 2024 21:56:12 +0000
Message-ID: <249616.c1913346493@nixpkgs.nixlore.dev>
In-Reply-To: <249616@nixpkgs.nixlore.dev>
References: <249616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249616#issuecomment-1913346493
X-GitHub-Login: sigmonsays
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting constant crashes with this error, trying to open a demo svg from axidraw (zip archive). File Axidraw-Examples-1.4/basic demos/Appolonius gasket.svg

Obtain demo svg from https://wiki.evilmadscientist.com/Axidraw_Examples
```
<pre>
 0# Inkscape::Application::crash_handler(int) in /nix/store/0hxz43jykzi4r8hkj65lqd4c25ybz743-inkscape-1.3.2/bin/../lib/inkscape/libinkscape_base.so.1.3.2.0
 1# 0x00007F745C855A70 in /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/libc.so.6
 2# gtk_widget_get_visible in /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0
 3# 0x00007F745D39454C in /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0
 4# 0x00007F745D38E907 in /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0
 5# g_closure_invoke in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
 6# 0x00007F745F3B94AD in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
 7# 0x00007F745F3BAB8C in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
 8# g_signal_emit_by_name in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
 9# g_cclosure_marshal_VOID__OBJECTv in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
10# 0x00007F745F3A66E9 in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
11# 0x00007F745F3BAD14 in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
12# g_signal_emit_valist in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
13# g_signal_emit in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
14# 0x00007F745D55328C in /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0
15# 0x00007F745D2D8F10 in /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0
16# 0x00007F745D5532BF in /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0
17# 0x00007F745D556444 in /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0
18# gtk_widget_unparent in /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0
19# 0x00007F745D2D42A9 in /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0
20# Gtk::Container_Class::remove_callback_normal(_GtkContainer*, _GtkWidget*) in /nix/store/qyq5fk8ypj8j8fvfppipj6fim2awqa32-gtkmm-3.24.8/lib/libgtkmm-3.0.so.1
21# g_cclosure_marshal_VOID__OBJECTv in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
22# 0x00007F745F3A66E9 in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
23# 0x00007F745F3BAD14 in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
24# g_signal_emit_valist in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
25# g_signal_emit in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
26# gtk_container_remove in /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0
27# 0x00007F745D55B164 in /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0
28# g_object_run_dispose in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
29# 0x00007F745D567D89 in /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0
30# Gtk::Container_Class::forall_vfunc_callback(_GtkContainer*, int, void (*)(_GtkWidget*, void*), void*) in /nix/store/qyq5fk8ypj8j8fvfppipj6fim2awqa32-gtkmm-3.24.8/lib/libgtkmm-3.0.so.1
31# 0x00007F745D327268 in /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0
32# g_closure_invoke in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
33# 0x00007F745F3B8FCA in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
34# 0x00007F745F3BAB8C in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
35# g_signal_emit_valist in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
36# g_signal_emit in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
37# 0x00007F745D55B240 in /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0
38# 0x00007F745D56EE18 in /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0
39# g_object_run_dispose in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
40# Gtk::Window::_release_c_instance() in /nix/store/qyq5fk8ypj8j8fvfppipj6fim2awqa32-gtkmm-3.24.8/lib/libgtkmm-3.0.so.1
41# Gtk::FileChooserDialog::~FileChooserDialog() in /nix/store/qyq5fk8ypj8j8fvfppipj6fim2awqa32-gtkmm-3.24.8/lib/libgtkmm-3.0.so.1
42# Inkscape::UI::Dialog::FileOpenDialogImplGtk::~FileOpenDialogImplGtk() in /nix/store/0hxz43jykzi4r8hkj65lqd4c25ybz743-inkscape-1.3.2/bin/../lib/inkscape/libinkscape_base.so.1.3.2.0
43# Inkscape::UI::Dialog::StartScreen::load_document() in /nix/store/0hxz43jykzi4r8hkj65lqd4c25ybz743-inkscape-1.3.2/bin/../lib/inkscape/libinkscape_base.so.1.3.2.0
44# Glib::SignalProxyNormal::slot0_void_callback(_GObject*, void*) in /nix/store/lzbbssdyg9q0rw8prf64xj9af1a4djcq-glibmm-2.66.6/lib/libglibmm-2.4.so.1
45# g_closure_invoke in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
46# 0x00007F745F3B984F in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
47# 0x00007F745F3BAB8C in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
48# g_signal_emit_valist in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
49# g_signal_emit in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
50# 0x00007F745D2E84B0 in /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0
51# Gtk::Button_Class::released_callback(_GtkButton*) in /nix/store/qyq5fk8ypj8j8fvfppipj6fim2awqa32-gtkmm-3.24.8/lib/libgtkmm-3.0.so.1
52# 0x00007F745F3A66E9 in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
53# 0x00007F745F3BAD14 in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
54# g_signal_emit_valist in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
55# g_signal_emit in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
56# 0x00007F745D2E6800 in /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0
57# 0x00007F745D2A4829 in /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0
58# 0x00007F745F3A66E9 in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
59# 0x00007F745F3BAD14 in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
60# g_signal_emit_valist in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
61# g_signal_emit in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
62# 0x00007F745D3BC736 in /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0
63# g_cclosure_marshal_VOID__BOXEDv in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
64# 0x00007F745F3A66E9 in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
65# 0x00007F745F3BAD14 in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
66# g_signal_emit_valist in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
67# g_signal_emit in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
68# 0x00007F745D3B9873 in /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0
69# 0x00007F745D3BAE53 in /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0
70# 0x00007F745D3BDF05 in /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0
71# gtk_event_controller_handle_event in /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0
72# 0x00007F745D54FD7D in /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0
73# Gtk::Widget::on_button_release_event(_GdkEventButton*) in /nix/store/qyq5fk8ypj8j8fvfppipj6fim2awqa32-gtkmm-3.24.8/lib/libgtkmm-3.0.so.1
74# Gtk::Widget_Class::button_release_event_callback(_GtkWidget*, _GdkEventButton*) in /nix/store/qyq5fk8ypj8j8fvfppipj6fim2awqa32-gtkmm-3.24.8/lib/libgtkmm-3.0.so.1
75# 0x00007F745D29DF34 in /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0
76# 0x00007F745F3A66E9 in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
77# 0x00007F745F3BA0CA in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
78# g_signal_emit_valist in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
79# g_signal_emit in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
80# 0x00007F745D5517D4 in /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0
81# 0x00007F745D4056CE in /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0
82# gtk_main_do_event in /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0
83# 0x00007F745DD32715 in /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgdk-3.so.0
84# 0x00007F745DD8AF02 in /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgdk-3.so.0
85# 0x00007F745ED220D7 in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libglib-2.0.so.0
86# 0x00007F745ED24FF7 in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libglib-2.0.so.0
87# g_main_loop_run in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libglib-2.0.so.0
88# gtk_dialog_run in /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0
89# InkscapeApplication::on_activate() in /nix/store/0hxz43jykzi4r8hkj65lqd4c25ybz743-inkscape-1.3.2/bin/../lib/inkscape/libinkscape_base.so.1.3.2.0
90# Glib::SignalProxyNormal::slot0_void_callback(_GObject*, void*) in /nix/store/lzbbssdyg9q0rw8prf64xj9af1a4djcq-glibmm-2.66.6/lib/libglibmm-2.4.so.1
91# g_closure_invoke in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
92# 0x00007F745F3B984F in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
93# 0x00007F745F3BAB8C in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
94# g_signal_emit_valist in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
95# g_signal_emit in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0
96# 0x00007F745EEF8AD8 in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgio-2.0.so.0
97# g_application_run in /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgio-2.0.so.0
98# main in inkscape
99# 0x00007F745C83FFCE in /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/libc.so.6
100# __libc_start_main in /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/libc.so.6
101# _start in inkscape
</pre>
<details><summary>System info</summary>
Inkscape 1.3.2 (091e20ef0f, 2023-11-25)

    GLib version:     2.78.1
    GTK version:      3.24.38
    glibmm version:   2.66.6
    gtkmm version:    3.24.8
    libxml2 version:  2.11.5
    libxslt version:  1.1.38
    Cairo version:    1.18.0
    Pango version:    1.51.0
    HarfBuzz version: 7.3.0

    OS version:       NixOS 23.11 (Tapir)
</details>
```
```
0 sig@desktop3:~ λ  nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/k3bdc93j9farp9wpxp9lwjzwvss5jsy4-nix-info
copying path '/nix/store/k3bdc93j9farp9wpxp9lwjzwvss5jsy4-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.73, NixOS, 23.11 (Tapir), 23.11.20240117.8bf65f1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
