From: "oyren" <oyren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME gtd app
Date: Tue, 04 Aug 2020 20:44:59 +0000
Message-ID: <93370.c668816087@nixpkgs.nixlore.dev>
In-Reply-To: <93370@nixpkgs.nixlore.dev>
References: <93370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93370#issuecomment-668816087
X-GitHub-Login: oyren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank again @jtojnar , I updated the [branch](https://github.com/oyren/nixpkgs/tree/add-gtg). Anddddd I'm stuck again :disappointed:  . Not even sure if this is a problem of software or packing.
```bash
~> gtg
/nix/store/hl0j3abxn60dw4fd25y648gzg5293laz-python3.8-pygobject-3.36.0/lib/python3.8/site-packages/gi/module.py:171: Warning: cannot register existing type 'AtkImplementorIface'
  g_type = info.get_g_type()
/nix/store/hl0j3abxn60dw4fd25y648gzg5293laz-python3.8-pygobject-3.36.0/lib/python3.8/site-packages/gi/module.py:205: Warning: g_type_get_qdata: assertion 'node != NULL' failed
  type_ = g_type.pytype
/nix/store/hl0j3abxn60dw4fd25y648gzg5293laz-python3.8-pygobject-3.36.0/lib/python3.8/site-packages/gi/types.py:250: Warning: cannot register existing type 'AtkImplementorIface'
  register_interface_info(cls.__info__.get_g_type())
Traceback (most recent call last):
  File "/nix/store/23nmn5vxwnfg3999lbvxxzyp1jr5idp9-gtg-0.4/bin/..gtg-wrapped-wrapped", line 63, in <module>
    from GTG.gtk.application import Application
  File "/nix/store/23nmn5vxwnfg3999lbvxxzyp1jr5idp9-gtg-0.4/lib/python3.8/site-packages/GTG/gtk/application.py", line 21, in <module>
    from gi.repository import Gtk, Gdk, Gio
  File "<frozen importlib._bootstrap>", line 991, in _find_and_load
  File "<frozen importlib._bootstrap>", line 975, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 655, in _load_unlocked
  File "<frozen importlib._bootstrap>", line 618, in _load_backward_compatible
  File "/nix/store/hl0j3abxn60dw4fd25y648gzg5293laz-python3.8-pygobject-3.36.0/lib/python3.8/site-packages/gi/importer.py", line 146, in load_module
    dynamic_module = load_overrides(introspection_module)
  File "/nix/store/hl0j3abxn60dw4fd25y648gzg5293laz-python3.8-pygobject-3.36.0/lib/python3.8/site-packages/gi/overrides/__init__.py", line 118, in load_overrides
    override_mod = importlib.import_module(override_package_name)
  File "/nix/store/8hf2rpqx8fnx6a3jm9pvn0d40c065zxl-python3-3.8.3/lib/python3.8/importlib/__init__.py", line 127, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "/nix/store/hl0j3abxn60dw4fd25y648gzg5293laz-python3.8-pygobject-3.36.0/lib/python3.8/site-packages/gi/overrides/Gtk.py", line 136, in <module>
    class Widget(Gtk.Widget):
  File "/nix/store/hl0j3abxn60dw4fd25y648gzg5293laz-python3.8-pygobject-3.36.0/lib/python3.8/site-packages/gi/module.py", line 176, in __getattr__
    interfaces = tuple(interface for interface in get_interfaces_for_object(info)
  File "/nix/store/hl0j3abxn60dw4fd25y648gzg5293laz-python3.8-pygobject-3.36.0/lib/python3.8/site-packages/gi/module.py", line 102, in get_interfaces_for_object
    interfaces.append(getattr(module, name))
  File "/nix/store/hl0j3abxn60dw4fd25y648gzg5293laz-python3.8-pygobject-3.36.0/lib/python3.8/site-packages/gi/module.py", line 215, in __getattr__
    wrapper = metaclass(name, bases, dict_)
  File "/nix/store/hl0j3abxn60dw4fd25y648gzg5293laz-python3.8-pygobject-3.36.0/lib/python3.8/site-packages/gi/types.py", line 250, in __init__
    register_interface_info(cls.__info__.get_g_type())
TypeError: must be an interface
```
