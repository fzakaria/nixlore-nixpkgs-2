From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: 2021.12.3 -> 2022.1.1
Date: Wed, 19 Jan 2022 11:22:22 +0000
Message-ID: <155607.c1016360573@nixpkgs.nixlore.dev>
In-Reply-To: <155607@nixpkgs.nixlore.dev>
References: <155607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155607#issuecomment-1016360573
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```python
ERROR Error copying file /nix/store/54ilg87nvk4wkrxl1qv5y5jjpqbj5vvq-esphome-2022.1.0/lib/python3.9/site-packages/esphome/components/esp8266/post_build.py.script to .esphome/build/esphome-02f841/post_build.py: [Errno 2] No such file or directory: '/nix/store/54ilg87nvk4wkrxl1qv5y5jjpqbj5vvq-esphome-2022.1.0/lib/python3.9/site-packages/esphome/components/esp8266/post_build.py.script'
Traceback (most recent call last):
  File "/nix/store/54ilg87nvk4wkrxl1qv5y5jjpqbj5vvq-esphome-2022.1.0/lib/python3.9/site-packages/esphome/helpers.py", line 240, in copy_file_if_changed
    shutil.copy(src, dst)
  File "/nix/store/dn4fwp0yx6nsa85cr20cwvdmg64xwmcy-python3-3.9.9/lib/python3.9/shutil.py", line 427, in copy
    copyfile(src, dst, follow_symlinks=follow_symlinks)
  File "/nix/store/dn4fwp0yx6nsa85cr20cwvdmg64xwmcy-python3-3.9.9/lib/python3.9/shutil.py", line 264, in copyfile
    with open(src, 'rb') as fsrc:
FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/54ilg87nvk4wkrxl1qv5y5jjpqbj5vvq-esphome-2022.1.0/lib/python3.9/site-packages/esphome/components/esp8266/post_build.py.script'

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/54ilg87nvk4wkrxl1qv5y5jjpqbj5vvq-esphome-2022.1.0/lib/python3.9/site-packages/esphome/__main__.py", line 812, in run_esphome
    rc = POST_CONFIG_ACTIONS[args.command](args, config)
  File "/nix/store/54ilg87nvk4wkrxl1qv5y5jjpqbj5vvq-esphome-2022.1.0/lib/python3.9/site-packages/esphome/__main__.py", line 366, in command_run
    exit_code = write_cpp(config)
  File "/nix/store/54ilg87nvk4wkrxl1qv5y5jjpqbj5vvq-esphome-2022.1.0/lib/python3.9/site-packages/esphome/__main__.py", line 160, in write_cpp
    return write_cpp_file()
  File "/nix/store/54ilg87nvk4wkrxl1qv5y5jjpqbj5vvq-esphome-2022.1.0/lib/python3.9/site-packages/esphome/__main__.py", line 178, in write_cpp_file
    writer.write_cpp(code_s)
  File "/nix/store/54ilg87nvk4wkrxl1qv5y5jjpqbj5vvq-esphome-2022.1.0/lib/python3.9/site-packages/esphome/writer.py", line 328, in write_cpp
    copy_src_tree()
  File "/nix/store/54ilg87nvk4wkrxl1qv5y5jjpqbj5vvq-esphome-2022.1.0/lib/python3.9/site-packages/esphome/writer.py", line 296, in copy_src_tree
    copy_files()
  File "/nix/store/54ilg87nvk4wkrxl1qv5y5jjpqbj5vvq-esphome-2022.1.0/lib/python3.9/site-packages/esphome/components/esp8266/__init__.py", line 224, in copy_files
    copy_file_if_changed(
  File "/nix/store/54ilg87nvk4wkrxl1qv5y5jjpqbj5vvq-esphome-2022.1.0/lib/python3.9/site-packages/esphome/helpers.py", line 244, in copy_file_if_changed
    raise EsphomeError(f"Error copying file {src} to {dst}: {err}") from err
esphome.core.EsphomeError: Error copying file /nix/store/54ilg87nvk4wkrxl1qv5y5jjpqbj5vvq-esphome-2022.1.0/lib/python3.9/site-packages/esphome/components/esp8266/post_build.py.script to .esphome/build/esphome-02f841/post_build.py: [Errno 2] No such file or directory: '/nix/store/54ilg87nvk4wkrxl1qv5y5jjpqbj5vvq-esphome-2022.1.0/lib/python3.9/site-packages/esphome/components/esp8266/post_build.py.script'
```

https://github.com/esphome/issues/issues/2958
