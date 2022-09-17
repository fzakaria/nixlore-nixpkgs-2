From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tests fail for python3Packages.dask-jobqueue
Date: Sat, 17 Sep 2022 16:03:46 +0000
Message-ID: <191677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191677
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `python3Packages.dask-jobqueue`

### Build log
```
==================================== ERRORS ====================================
___________________ ERROR at setup of test_command_template ____________________
file /build/dask-jobqueue-0.7.4/dask_jobqueue/tests/test_jobqueue_core.py, line 31
  def test_command_template(Cluster):
E       fixture 'Cluster' not found
>       available fixtures: cache, capfd, capfdbinary, caplog, capsys, capsysbinary, doctest_namespace, event_loop, monkeypatch, pytestconfig, record_property, record_testsuite_property, record_xml_attribute, recwarn, tmp_path, tmp_path_factory, tmpdir, tmpdir_factory, unused_tcp_port, unused_tcp_port_factory, unused_udp_port, unused_udp_port_factory
>       use 'pytest --fixtures [testpath]' for help on them.

/build/dask-jobqueue-0.7.4/dask_jobqueue/tests/test_jobqueue_core.py:31
___________________ ERROR at setup of test_shebang_settings ____________________
file /build/dask-jobqueue-0.7.4/dask_jobqueue/tests/test_jobqueue_core.py, line 53
  def test_shebang_settings(Cluster, request):
E       fixture 'Cluster' not found
>       available fixtures: cache, capfd, capfdbinary, caplog, capsys, capsysbinary, doctest_namespace, event_loop, monkeypatch, pytestconfig, record_property, record_testsuite_property, record_xml_attribute, recwarn, tmp_path, tmp_path_factory, tmpdir, tmpdir_factory, unused_tcp_port, unused_tcp_port_factory, unused_udp_port, unused_udp_port_factory
>       use 'pytest --fixtures [testpath]' for help on them.

/build/dask-jobqueue-0.7.4/dask_jobqueue/tests/test_jobqueue_core.py:53
____________________ ERROR at setup of test_dashboard_link _____________________
file /build/dask-jobqueue-0.7.4/dask_jobqueue/tests/test_jobqueue_core.py, line 72
  def test_dashboard_link(Cluster):
E       fixture 'Cluster' not found
>       available fixtures: cache, capfd, capfdbinary, caplog, capsys, capsysbinary, doctest_namespace, event_loop, monkeypatch, pytestconfig, record_property, record_testsuite_property, record_xml_attribute, recwarn, tmp_path, tmp_path_factory, tmpdir, tmpdir_factory, unused_tcp_port, unused_tcp_port_factory, unused_udp_port, unused_udp_port_factory
>       use 'pytest --fixtures [testpath]' for help on them.

/build/dask-jobqueue-0.7.4/dask_jobqueue/tests/test_jobqueue_core.py:72
______________________ ERROR at setup of test_forward_ip _______________________
file /build/dask-jobqueue-0.7.4/dask_jobqueue/tests/test_jobqueue_core.py, line 77
  def test_forward_ip(Cluster):
E       fixture 'Cluster' not found
>       available fixtures: cache, capfd, capfdbinary, caplog, capsys, capsysbinary, doctest_namespace, event_loop, monkeypatch, pytestconfig, record_property, record_testsuite_property, record_xml_attribute, recwarn, tmp_path, tmp_path_factory, tmpdir, tmpdir_factory, unused_tcp_port, unused_tcp_port_factory, unused_udp_port, unused_udp_port_factory
>       use 'pytest --fixtures [testpath]' for help on them.

/build/dask-jobqueue-0.7.4/dask_jobqueue/tests/test_jobqueue_core.py:77
_____________________ ERROR at setup of test_log_directory _____________________
file /build/dask-jobqueue-0.7.4/dask_jobqueue/tests/test_jobqueue_core.py, line 163
  def test_log_directory(Cluster, tmpdir):
E       fixture 'Cluster' not found
>       available fixtures: cache, capfd, capfdbinary, caplog, capsys, capsysbinary, doctest_namespace, event_loop, monkeypatch, pytestconfig, record_property, record_testsuite_property, record_xml_attribute, recwarn, tmp_path, tmp_path_factory, tmpdir, tmpdir_factory, unused_tcp_port, unused_tcp_port_factory, unused_udp_port, unused_udp_port_factory
>       use 'pytest --fixtures [testpath]' for help on them.

/build/dask-jobqueue-0.7.4/dask_jobqueue/tests/test_jobqueue_core.py:163
_____________ ERROR at setup of test_cluster_has_cores_and_memory ______________
file /build/dask-jobqueue-0.7.4/dask_jobqueue/tests/test_jobqueue_core.py, line 197
  def test_cluster_has_cores_and_memory(Cluster):
E       fixture 'Cluster' not found
>       available fixtures: cache, capfd, capfdbinary, caplog, capsys, capsysbinary, doctest_namespace, event_loop, monkeypatch, pytestconfig, record_property, record_testsuite_property, record_xml_attribute, recwarn, tmp_path, tmp_path_factory, tmpdir, tmpdir_factory, unused_tcp_port, unused_tcp_port_factory, unused_udp_port, unused_udp_port_factory
>       use 'pytest --fixtures [testpath]' for help on them.

/build/dask-jobqueue-0.7.4/dask_jobqueue/tests/test_jobqueue_core.py:197
__________ ERROR at setup of test_default_number_of_worker_processes ___________
file /build/dask-jobqueue-0.7.4/dask_jobqueue/tests/test_jobqueue_core.py, line 250
  def test_default_number_of_worker_processes(Cluster):
E       fixture 'Cluster' not found
>       available fixtures: cache, capfd, capfdbinary, caplog, capsys, capsysbinary, doctest_namespace, event_loop, monkeypatch, pytestconfig, record_property, record_testsuite_property, record_xml_attribute, recwarn, tmp_path, tmp_path_factory, tmpdir, tmpdir_factory, unused_tcp_port, unused_tcp_port_factory, unused_udp_port, unused_udp_port_factory
>       use 'pytest --fixtures [testpath]' for help on them.

/build/dask-jobqueue-0.7.4/dask_jobqueue/tests/test_jobqueue_core.py:250
___________________ ERROR at setup of test_scheduler_options ___________________
file /build/dask-jobqueue-0.7.4/dask_jobqueue/tests/test_jobqueue_core.py, line 260
  def test_scheduler_options(Cluster):
E       fixture 'Cluster' not found
>       available fixtures: cache, capfd, capfdbinary, caplog, capsys, capsysbinary, doctest_namespace, event_loop, monkeypatch, pytestconfig, record_property, record_testsuite_property, record_xml_attribute, recwarn, tmp_path, tmp_path_factory, tmpdir, tmpdir_factory, unused_tcp_port, unused_tcp_port_factory, unused_udp_port, unused_udp_port_factory
>       use 'pytest --fixtures [testpath]' for help on them.

/build/dask-jobqueue-0.7.4/dask_jobqueue/tests/test_jobqueue_core.py:260
______________ ERROR at setup of test_scheduler_options_interface ______________
file /build/dask-jobqueue-0.7.4/dask_jobqueue/tests/test_jobqueue_core.py, line 275
  def test_scheduler_options_interface(Cluster):
E       fixture 'Cluster' not found
>       available fixtures: cache, capfd, capfdbinary, caplog, capsys, capsysbinary, doctest_namespace, event_loop, monkeypatch, pytestconfig, record_property, record_testsuite_property, record_xml_attribute, recwarn, tmp_path, tmp_path_factory, tmpdir, tmpdir_factory, unused_tcp_port, unused_tcp_port_factory, unused_udp_port, unused_udp_port_factory
>       use 'pytest --fixtures [testpath]' for help on them.

/build/dask-jobqueue-0.7.4/dask_jobqueue/tests/test_jobqueue_core.py:275
_ ERROR at setup of test_cluster_error_scheduler_arguments_should_use_scheduler_options _
file /build/dask-jobqueue-0.7.4/dask_jobqueue/tests/test_jobqueue_core.py, line 310
  def test_cluster_error_scheduler_arguments_should_use_scheduler_options(Cluster):
E       fixture 'Cluster' not found
>       available fixtures: cache, capfd, capfdbinary, caplog, capsys, capsysbinary, doctest_namespace, event_loop, monkeypatch, pytestconfig, record_property, record_testsuite_property, record_xml_attribute, recwarn, tmp_path, tmp_path_factory, tmpdir, tmpdir_factory, unused_tcp_port, unused_tcp_port_factory, unused_udp_port, unused_udp_port_factory
>       use 'pytest --fixtures [testpath]' for help on them.

/build/dask-jobqueue-0.7.4/dask_jobqueue/tests/test_jobqueue_core.py:310
_________________ ERROR at setup of test_wrong_parameter_error _________________
file /build/dask-jobqueue-0.7.4/dask_jobqueue/tests/test_jobqueue_core.py, line 360
  def test_wrong_parameter_error(Cluster):
E       fixture 'Cluster' not found
>       available fixtures: cache, capfd, capfdbinary, caplog, capsys, capsysbinary, doctest_namespace, event_loop, monkeypatch, pytestconfig, record_property, record_testsuite_property, record_xml_attribute, recwarn, tmp_path, tmp_path_factory, tmpdir, tmpdir_factory, unused_tcp_port, unused_tcp_port_factory, unused_udp_port, unused_udp_port_factory
>       use 'pytest --fixtures [testpath]' for help on them.

/build/dask-jobqueue-0.7.4/dask_jobqueue/tests/test_jobqueue_core.py:360
=============================== warnings summary ===============================
dask_jobqueue/lsf.py:1
  /build/dask-jobqueue-0.7.4/dask_jobqueue/lsf.py:1: DeprecationWarning: The distutils package is deprecated and slated for removal in Python 3.12. Use setuptools or check PEP 632 for potential alternatives
    from distutils.version import LooseVersion

dask_jobqueue/tests/test_jobqueue_core.py:371
  /build/dask-jobqueue-0.7.4/dask_jobqueue/tests/test_jobqueue_core.py:371: PytestUnknownMarkWarning: Unknown pytest.mark.xfail_env - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.xfail_env({"htcondor": "#535 no shared filesystem in htcondor ci"})

dask_jobqueue/tests/test_jobqueue_core.py:372
  /build/dask-jobqueue-0.7.4/dask_jobqueue/tests/test_jobqueue_core.py:372: PytestUnknownMarkWarning: Unknown pytest.mark.xfail_env - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.xfail_env({"slurm": "#535 no shared filesystem in slurm ci"})

dask_jobqueue/tests/test_jobqueue_core.py:419
  /build/dask-jobqueue-0.7.4/dask_jobqueue/tests/test_jobqueue_core.py:419: PytestUnknownMarkWarning: Unknown pytest.mark.xfail_env - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.xfail_env({"htcondor": "#535 no shared filesystem in htcondor ci"})

dask_jobqueue/tests/test_jobqueue_core.py:420
  /build/dask-jobqueue-0.7.4/dask_jobqueue/tests/test_jobqueue_core.py:420: PytestUnknownMarkWarning: Unknown pytest.mark.xfail_env - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.xfail_env({"slurm": "#535 no shared filesystem in slurm ci"})

dask_jobqueue/tests/test_jobqueue_core.py:463
  /build/dask-jobqueue-0.7.4/dask_jobqueue/tests/test_jobqueue_core.py:463: PytestUnknownMarkWarning: Unknown pytest.mark.xfail_env - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.xfail_env({"htcondor": "#535 no shared filesystem in htcondor ci"})

dask_jobqueue/tests/test_jobqueue_core.py:464
  /build/dask-jobqueue-0.7.4/dask_jobqueue/tests/test_jobqueue_core.py:464: PytestUnknownMarkWarning: Unknown pytest.mark.xfail_env - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.xfail_env({"slurm": "#535 no shared filesystem in slurm ci"})

dask_jobqueue/tests/test_jobqueue_core.py:465
  /build/dask-jobqueue-0.7.4/dask_jobqueue/tests/test_jobqueue_core.py:465: PytestUnknownMarkWarning: Unknown pytest.mark.xfail_env - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.xfail_env({"pbs": "current directory (pbsuser home) not shared"})

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR dask_jobqueue/tests/test_jobqueue_core.py::test_command_template
ERROR dask_jobqueue/tests/test_jobqueue_core.py::test_shebang_settings
ERROR dask_jobqueue/tests/test_jobqueue_core.py::test_dashboard_link
ERROR dask_jobqueue/tests/test_jobqueue_core.py::test_forward_ip
ERROR dask_jobqueue/tests/test_jobqueue_core.py::test_log_directory
ERROR dask_jobqueue/tests/test_jobqueue_core.py::test_cluster_has_cores_and_memory
ERROR dask_jobqueue/tests/test_jobqueue_core.py::test_default_number_of_worker_processes
ERROR dask_jobqueue/tests/test_jobqueue_core.py::test_scheduler_options
ERROR dask_jobqueue/tests/test_jobqueue_core.py::test_scheduler_options_interface
ERROR dask_jobqueue/tests/test_jobqueue_core.py::test_cluster_error_scheduler_arguments_should_use_scheduler_options
ERROR dask_jobqueue/tests/test_jobqueue_core.py::test_wrong_parameter_error
====== 11 passed, 8 skipped, 4 deselected, 8 warnings, 11 errors in 0.87s ======
builder for '/nix/store/0083fvzlrhq6na1zjlzgmny5k4iqh0ha-python3.10-dask-jobqueue-0.7.4.drv' failed with exit code 1
```

### Additional context
Add any other context about the problem here.

### Notify maintainers
@costrouc 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191677
