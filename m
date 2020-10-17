From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynacl: 1.3.0 -> 1.4.0
Date: Sat, 17 Oct 2020 17:58:19 +0000
Message-ID: <100646.c711057572@nixpkgs.nixlore.dev>
In-Reply-To: <100646@nixpkgs.nixlore.dev>
References: <100646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100646#issuecomment-711057572
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

none of the failures look related to pynacl
```
builder for '/nix/store/wlja5zqnllg6w0w8h09dl9a70pww4zgn-python3.7-patator-0.9.drv' failed with exit code 1; last 10 log lines:
  installing
  Executing pipInstallPhase
  /build/patator-0.9/dist /build/patator-0.9
  Processing ./patator-0.9-py3-none-any.whl
  Requirement already satisfied: mysqlclient in /nix/store/b55pirfm30pfrzb8f05s2f85kvy7djq6-python3.7-mysqlclient-2.0.1/lib/python3.7/site-packages (from patator==0.9) (2.0.1)
  Requirement already satisfied: paramiko in /nix/store/3s6lmp4k6c9hywxd1b9h1rmcprilml6w-python3.7-paramiko-2.7.1/lib/python3.7/site-packages (from patator==0.9) (2.7.1)
  Requirement already satisfied: IPy in /nix/store/3yxd09m552dar7vxxnrak9pq85s66jhq-python3.7-IPy-1.00/lib/python3.7/site-packages (from patator==0.9) (1.0)
  Requirement already satisfied: ajpy in /nix/store/3j6281qkazf55ijf8znmrw8m87dkpjym-python3.7-ajpy-0.0.5/lib/python3.7/site-packages (from patator==0.9) (0.0.5)
  ERROR: Could not find a version that satisfies the requirement pysqlcipher3 (from patator==0.9) (from versions: none)
  ERROR: No matching distribution found for pysqlcipher3 (from patator==0.9)
builder for '/nix/store/zf1viajm1mdmsxbhq5cy078x1imwzsm9-ibtws_9542.jar.drv' failed with exit code 1; last 10 log lines:

  ***
  This nix expression requires that ibtws_9542.jar is already part of the store.
  Download the TWS from
  https://download2.interactivebrokers.com/download/unixmacosx_latest.jar,
  rename the file to ibtws_9542.jar, and add it to the nix store with
  "nix-prefetch-url file://$PWD/ibtws_9542.jar".

  ***
builder for '/nix/store/irzahy7g1pk77f3n1q7mibpihl8i1g3v-jdk-8u261-linux-x64.tar.gz.drv' failed with exit code 1; last 10 log lines:
  ***
  Unfortunately, we cannot download file jdk-8u261-linux-x64.tar.gz automatically.
  Please go to http://www.oracle.com/technetwork/java/javase/downloads/jdk8-downloads-2133151.html to download it yourself, and add it to the Nix store
  using either
    nix-store --add-fixed sha256 jdk-8u261-linux-x64.tar.gz
  or
    nix-prefetch-url --type sha256 file:///path/to/jdk-8u261-linux-x64.tar.gz

  ***
cannot build derivation '/nix/store/y0zvlj9ph5sy8dkzdjmz1yq0zymbk23z-oraclejdk-8u261.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zva873brj6p7shfg6vpv8jdbvzb807c7-ib-tws-9542.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/dmfxy06xwx213xicf19yk9598fr3zr73-ib-controller-2.14.0.drv': 2 dependencies couldn't be built
builder for '/nix/store/4bvs5nmh5frpdnnq202pmn21yacyrsza-python3.8-patator-0.9.drv' failed with exit code 1; last 10 log lines:
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/patator-0.9/dist /build/patator-0.9
  Processing ./patator-0.9-py3-none-any.whl
  Requirement already satisfied: ajpy in /nix/store/ycv63s2w4n4acai4gr50sgcziywy1b2l-python3.8-ajpy-0.0.5/lib/python3.8/site-packages (from patator==0.9) (0.0.5)
  Requirement already satisfied: cx-Oracle in /nix/store/mgb44wdi3v5cdj5hm0xj5n1ip6mr3cc9-python3.8-cx_Oracle-8.0.1/lib/python3.8/site-packages (from patator==0.9) (8.0.1)
  Requirement already satisfied: pyasn1 in /nix/store/0zda5a0kiygppbc3m1mh1m8b755hwgwv-python3.8-pyasn1-0.4.8/lib/python3.8/site-packages (from patator==0.9) (0.4.8)
  ERROR: Could not find a version that satisfies the requirement psycopg2-binary (from patator==0.9) (from versions: none)
  ERROR: No matching distribution found for psycopg2-binary (from patator==0.9)
builder for '/nix/store/n7qqjdiv93cxcpxlxgpdqzfip39z7bis-aws-sam-cli-1.0.0rc1.drv' failed with exit code 1; last 10 log lines:
  /build/aws-sam-cli-1.0.0rc1/dist /build/aws-sam-cli-1.0.0rc1
  Processing ./aws_sam_cli-1.0.0rc1-py3-none-any.whl
  Requirement already satisfied: jmespath~=0.10.0 in /nix/store/7gfgx5lj41bmvvc9rqr0cc7j32cnypjv-python3.8-jmespath-0.10.0/lib/python3.8/site-packages (from aws-sam-cli==1.0.0rc1) (0.10.0)
  Requirement already satisfied: docker~=4.0 in /nix/store/101m8z6c9z80d32dkr7f1faj8k0jqdy3-python3.8-docker-4.3.1/lib/python3.8/site-packages (from aws-sam-cli==1.0.0rc1) (4.3.1)
  Requirement already satisfied: requests~=2.24 in /nix/store/y63ix8qlf3x877fb3hil8iv3jqpg28qc-python3.8-requests-2.24.0/lib/python3.8/site-packages (from aws-sam-cli==1.0.0rc1) (2.24.0)
  Requirement already satisfied: cookiecutter~=1.6.0 in /nix/store/sb63jmjzhm9m1pfnxz6gdqvbdrdkf96p-python3.8-cookiecutter-1.6.0/lib/python3.8/site-packages (from aws-sam-cli==1.0.0rc1) (1.6.0)
  Requirement already satisfied: python-dateutil~=2.6 in /nix/store/a0mnjz399cbz51bjj2l01dld7fvvg0xw-python3.8-python-dateutil-2.8.1/lib/python3.8/site-packages (from aws-sam-cli==1.0.0rc1) (2.8.1)
  Requirement already satisfied: aws-lambda-builders==0.9.0 in /nix/store/0y93pnazm8i6xmzngvjq017m5b7z6mck-python3.8-aws-lambda-builders-0.9.0/lib/python3.8/site-packages (from aws-sam-cli==1.0.0rc1) (0.9.0)
  ERROR: Could not find a version that satisfies the requirement boto3~=1.14.3 (from aws-sam-cli==1.0.0rc1) (from versions: none)
  ERROR: No matching distribution found for boto3~=1.14.3 (from aws-sam-cli==1.0.0rc1)
builder for '/nix/store/awl9v6fy4h4c9fj93gvi78wsw0lfzm2x-python3.7-google-cloud-bigquery-1.26.1.drv' failed with exit code 2; last 10 log lines:

  /nix/store/0xwda3ysx3lkbl98vhgfk8n827xh4isa-python3.7-googleapis-common-protos-1.52.0/lib/python3.7/site-packages/google/api/client_pb2.py:98
    /nix/store/0xwda3ysx3lkbl98vhgfk8n827xh4isa-python3.7-googleapis-common-protos-1.52.0/lib/python3.7/site-packages/google/api/client_pb2.py:98: DeprecationWarning: Call to deprecated create function FieldDescriptor(). Note: Create unlinked descriptors is going to go away. Please use get/find descriptors from generated code or query the descriptor_pool.
      file=DESCRIPTOR,

  -- Docs: https://docs.pytest.org/en/latest/warnings.html
  =========================== short test summary info ============================
  ERROR tests/unit/test_client.py
  !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
  ======================== 34 warnings, 1 error in 2.25s =========================
builder for '/nix/store/2rd9zga7c1wwwmzxbd52i4a5wkc512n4-python3.8-google-cloud-bigquery-1.26.1.drv' failed with exit code 2; last 10 log lines:

  /nix/store/hw1jp73xxizcs2vrxykamxjjn01640y4-python3.8-googleapis-common-protos-1.52.0/lib/python3.8/site-packages/google/api/client_pb2.py:82
    /nix/store/hw1jp73xxizcs2vrxykamxjjn01640y4-python3.8-googleapis-common-protos-1.52.0/lib/python3.8/site-packages/google/api/client_pb2.py:82: DeprecationWarning: Call to deprecated create function FieldDescriptor(). Note: Create unlinked descriptors is going to go away. Please use get/find descriptors from generated code or query the descriptor_pool.
      method_signature = _descriptor.FieldDescriptor(

  -- Docs: https://docs.pytest.org/en/latest/warnings.html
  =========================== short test summary info ============================
  ERROR tests/unit/test_client.py
  !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
  ======================== 34 warnings, 1 error in 2.28s =========================
builder for '/nix/store/1hyz9g8yxxz9ambabghcn7macds4cwf2-python3.7-rpy2-3.2.6.drv' failed with exit code 2; last 10 log lines:

  rpy2/robjects/pandas2ri.py:34
    /build/rpy2-3.2.6/rpy2/robjects/pandas2ri.py:34: UserWarning: pandas >= 1.0 is not supported.
      warnings.warn('pandas >= 1.0 is not supported.')

  -- Docs: https://docs.pytest.org/en/latest/warnings.html
  =========================== short test summary info ============================
  ERROR rpy2/tests/ipython/test_ggplot.py - rpy2.rinterface_lib.embedded.RRunti...
  !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
  ========================= 2 warnings, 1 error in 7.77s =========================
builder for '/nix/store/imxijp2i6280xckbxhw6jwhzs4fcwc32-python3.8-rpy2-3.2.6.drv' failed with exit code 2; last 10 log lines:

  rpy2/robjects/pandas2ri.py:34
    /build/rpy2-3.2.6/rpy2/robjects/pandas2ri.py:34: UserWarning: pandas >= 1.0 is not supported.
      warnings.warn('pandas >= 1.0 is not supported.')

  -- Docs: https://docs.pytest.org/en/latest/warnings.html
  =========================== short test summary info ============================
  ERROR rpy2/tests/ipython/test_ggplot.py - rpy2.rinterface_lib.embedded.RRunti...
  !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
  ========================= 2 warnings, 1 error in 7.66s =========================
builder for '/nix/store/j84l8k5ydbd5zbj8kzl309agz12bw06z-python3.8-dask-glm-0.2.0.drv' failed with exit code 1; last 10 log lines:
  dask_glm/tests/test_admm.py::test_local_update[Normal-beta1-1000] PASSED [  3%]
  dask_glm/tests/test_admm.py::test_local_update[Normal-beta1-10000] PASSED [  4%]
  dask_glm/tests/test_admm.py::test_local_update[Normal-beta2-1000] PASSED [  4%]
  dask_glm/tests/test_admm.py::test_local_update[Normal-beta2-10000] PASSED [  5%]
  dask_glm/tests/test_admm.py::test_admm_with_large_lamduh[1-5-1000] PASSED [  5%]
  dask_glm/tests/test_admm.py::test_admm_with_large_lamduh[1-5-10000] PASSED [  6%]
  dask_glm/tests/test_admm.py::test_admm_with_large_lamduh[1-10-1000] PASSED [  6%]
  dask_glm/tests/test_admm.py::test_admm_with_large_lamduh[1-10-10000] PASSED [  6%]
  dask_glm/tests/test_admm.py::test_admm_with_large_lamduh[5-5-1000] PASSED [  7%]
  dask_glm/tests/test_admm.py::test_admm_with_large_lamduh[5-5-10000]
cannot build derivation '/nix/store/y4h3rvpavghc4ic499aw7isgzxlhqj70-python3.8-dask-ml-1.6.0.drv': 1 dependencies couldn't be built
builder for '/nix/store/67lymg5b96bbybn2j6qzpg5ygx8fr3im-python3.7-dask-glm-0.2.0.drv' failed with exit code 1; last 10 log lines:
  dask_glm/tests/test_admm.py::test_local_update[Normal-beta1-1000] PASSED [  3%]
  dask_glm/tests/test_admm.py::test_local_update[Normal-beta1-10000] PASSED [  4%]
  dask_glm/tests/test_admm.py::test_local_update[Normal-beta2-1000] PASSED [  4%]
  dask_glm/tests/test_admm.py::test_local_update[Normal-beta2-10000] PASSED [  5%]
  dask_glm/tests/test_admm.py::test_admm_with_large_lamduh[1-5-1000] PASSED [  5%]
  dask_glm/tests/test_admm.py::test_admm_with_large_lamduh[1-5-10000] PASSED [  6%]
  dask_glm/tests/test_admm.py::test_admm_with_large_lamduh[1-10-1000] PASSED [  6%]
  dask_glm/tests/test_admm.py::test_admm_with_large_lamduh[1-10-10000] PASSED [  6%]
  dask_glm/tests/test_admm.py::test_admm_with_large_lamduh[5-5-1000] PASSED [  7%]
  dask_glm/tests/test_admm.py::test_admm_with_large_lamduh[5-5-10000]
cannot build derivation '/nix/store/m7p6wr0dkqf04i9hg9v2040iw8asrnks-python3.7-dask-ml-1.6.0.drv': 1 dependencies couldn't be built
builder for '/nix/store/ssihvcyh6cmvgaf7yjj3vy81g402qkhz-python3.8-datashader-0.11.1.drv' failed with exit code 3; last 10 log lines:
      SlaveGateway(io=io, id=id, _startcount=2).serve()
    File "/nix/store/57k5fa01gnnhrb9y1z0j3ri7dgbfl1br-python3.8-execnet-1.7.1/lib/python3.8/site-packages/execnet/gateway_base.py", line 1055, in serve
      self._initreceive()
    File "/nix/store/57k5fa01gnnhrb9y1z0j3ri7dgbfl1br-python3.8-execnet-1.7.1/lib/python3.8/site-packages/execnet/gateway_base.py", line 957, in _initreceive
      self._receivepool.spawn(self._thread_receiver)
    File "/nix/store/57k5fa01gnnhrb9y1z0j3ri7dgbfl1br-python3.8-execnet-1.7.1/lib/python3.8/site-packages/execnet/gateway_base.py", line 315, in spawn
      self.execmodel.start(self._perform_spawn, (reply,))
    File "/nix/store/57k5fa01gnnhrb9y1z0j3ri7dgbfl1br-python3.8-execnet-1.7.1/lib/python3.8/site-packages/execnet/gateway_base.py", line 93, in exec_start
      self._start_new_thread(func, args)
  RuntimeError: can't start new thread
builder for '/nix/store/q22xfd0g8c72hdyfkmblkld1v0x78drj-homeassistant-0.116.4.drv' failed with exit code 3; last 10 log lines:
      SlaveGateway(io=io, id=id, _startcount=2).serve()
    File "/nix/store/57k5fa01gnnhrb9y1z0j3ri7dgbfl1br-python3.8-execnet-1.7.1/lib/python3.8/site-packages/execnet/gateway_base.py", line 1055, in serve
      self._initreceive()
    File "/nix/store/57k5fa01gnnhrb9y1z0j3ri7dgbfl1br-python3.8-execnet-1.7.1/lib/python3.8/site-packages/execnet/gateway_base.py", line 957, in _initreceive
      self._receivepool.spawn(self._thread_receiver)
    File "/nix/store/57k5fa01gnnhrb9y1z0j3ri7dgbfl1br-python3.8-execnet-1.7.1/lib/python3.8/site-packages/execnet/gateway_base.py", line 315, in spawn
      self.execmodel.start(self._perform_spawn, (reply,))
    File "/nix/store/57k5fa01gnnhrb9y1z0j3ri7dgbfl1br-python3.8-execnet-1.7.1/lib/python3.8/site-packages/execnet/gateway_base.py", line 93, in exec_start
      self._start_new_thread(func, args)
  RuntimeError: can't start new thread
builder for '/nix/store/9dam7wpb3225bsl6mykg6ic5p76xw8qi-python3.8-tensorboardx-2.0.drv' failed with exit code 1; last 10 log lines:

  tests/test_caffe2.py: 13 tests with warnings
    /nix/store/pa513qidxn3l8air0clc1nhaywq8pdy6-python3.8-pytorch-1.6.0/lib/python3.8/site-packages/caffe2/python/brew.py:97: DeprecationWarning: inspect.getargspec() is deprecated since Python 3.0, use inspect.signature() or inspect.getfullargspec()
      var_names, _, varkw, _= inspect.getargspec(func)

  -- Docs: https://docs.pytest.org/en/latest/warnings.html
  =========================== short test summary info ============================
  FAILED tests/test_pytorch_graph.py::PytorchGraphTest::test_pytorch_graph - At...
  FAILED tests/test_pytorch_graph.py::PytorchGraphTest::test_wrong_input_size
  ========== 2 failed, 77 passed, 2 deselected, 116 warnings in 55.96s ===========
builder for '/nix/store/xl73dcbz3b9w0vrqsfmdasz1wjr62pkl-python3.8-xgboost-0.90.drv' failed with exit code 134; last 10 log lines:
  /nix/store/iq3bpfzia526wk5yd35lfkgxh78i8ipi-python3.8-xgboost-0.90/lib/python3.8/site-packages/xgboost/dmlc-core/scripts/lint.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/346skv0d24rqnf4npknbp9h5bs14j8zy-python3-3.8.6/bin/python3"
  /nix/store/iq3bpfzia526wk5yd35lfkgxh78i8ipi-python3.8-xgboost-0.90/lib/python3.8/site-packages/xgboost/dmlc-core/tracker/dmlc_tracker/launcher.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/346skv0d24rqnf4npknbp9h5bs14j8zy-python3-3.8.6/bin/python3"
  /nix/store/iq3bpfzia526wk5yd35lfkgxh78i8ipi-python3.8-xgboost-0.90/lib/python3.8/site-packages/xgboost/dmlc-core/tracker/dmlc-submit: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/346skv0d24rqnf4npknbp9h5bs14j8zy-python3-3.8.6/bin/python3"
  checking for references to /build/ in /nix/store/iq3bpfzia526wk5yd35lfkgxh78i8ipi-python3.8-xgboost-0.90...
  Executing pythonRemoveTestsDir
  Finished executing pythonRemoveTestsDir
  running install tests
  ....terminate called after throwing an instance of 'std::system_error'
    what():  Resource temporarily unavailable
  /nix/store/q1zjp9grl4w92qalkdqjs2bj5d0pf8ih-stdenv-linux/setup: line 1302:   394 Aborted                 (core dumped) nosetests ../tests/python
cannot build derivation '/nix/store/3hpyx0ka08d2wmvd0i0vjsqcal04d3jb-python3.8-dask-xgboost-0.1.11.drv': 1 dependencies couldn't be built
builder for '/nix/store/8v0x2qyqy1vq6lshh4g6v0ndkzghyavq-python3.7-tensorboardx-2.0.drv' failed with exit code 1; last 10 log lines:

  tests/test_caffe2.py: 13 tests with warnings
    /nix/store/2zlyjj0dz533c1zxvxa3hv2ags0a2vdn-python3.7-pytorch-1.6.0/lib/python3.7/site-packages/caffe2/python/brew.py:97: DeprecationWarning: inspect.getargspec() is deprecated since Python 3.0, use inspect.signature() or inspect.getfullargspec()
      var_names, _, varkw, _= inspect.getargspec(func)

  -- Docs: https://docs.pytest.org/en/latest/warnings.html
  =========================== short test summary info ============================
  FAILED tests/test_pytorch_graph.py::PytorchGraphTest::test_pytorch_graph - At...
  FAILED tests/test_pytorch_graph.py::PytorchGraphTest::test_wrong_input_size
  ========== 2 failed, 77 passed, 2 deselected, 116 warnings in 59.95s ===========
builder for '/nix/store/l2di91jaaizzgr7h1j0ddqfjxmk9n38j-python3.7-imbalanced-learn-0.7.0.drv' failed with exit code 1; last 10 log lines:
  imblearn/datasets/tests/test_imbalance.py::test_make_imbalanced_iris[sampling_strategy1-expected_counts1-array]
    /nix/store/2w5kij5wg8ydpd37ihknvw24wmis2vv1-python3.7-scikit-learn-0.23.2/lib/python3.7/site-packages/sklearn/datasets/_openml.py:57: RuntimeWarning: Invalid cache, redownloading file
      warn("Invalid cache, redownloading file", RuntimeWarning)

  -- Docs: https://docs.pytest.org/en/latest/warnings.html
  =========================== short test summary info ============================
  SKIPPED [2] /build/imbalanced-learn-0.7.0/imblearn/keras/tests/test_generator.py:8: could not import 'keras': No module named 'keras'
  SKIPPED [2] /nix/store/hd4a4013mshswwqkkiflm2lmfp7fxivb-python3.7-pytest-5.4.3/lib/python3.7/site-packages/_pytest/unittest.py:258: Zenodo dataset can not be loaded.
  SKIPPED [1] /nix/store/hd4a4013mshswwqkkiflm2lmfp7fxivb-python3.7-pytest-5.4.3/lib/python3.7/site-packages/_pytest/doctest.py:403: all tests skipped by +SKIP option
  = 4 failed, 318 passed, 5 skipped, 1151 deselected, 4 warnings in 65.60s (0:01:05) =
builder for '/nix/store/6pgy1scpbqj14pimdijj2la6ci8nyy6y-python3.8-imbalanced-learn-0.7.0.drv' failed with exit code 1; last 10 log lines:
  imblearn/datasets/tests/test_imbalance.py::test_make_imbalanced_iris[sampling_strategy1-expected_counts1-array]
    /nix/store/jqwycjkwsqlsv9vmm5arpilc8im161dy-python3.8-scikit-learn-0.23.2/lib/python3.8/site-packages/sklearn/datasets/_openml.py:57: RuntimeWarning: Invalid cache, redownloading file
      warn("Invalid cache, redownloading file", RuntimeWarning)

  -- Docs: https://docs.pytest.org/en/latest/warnings.html
  =========================== short test summary info ============================
  SKIPPED [2] /build/imbalanced-learn-0.7.0/imblearn/keras/tests/test_generator.py:8: could not import 'keras': No module named 'keras'
  SKIPPED [2] /nix/store/lzggwjry1sc5zh1mwmbnarp978da4isk-python3.8-pytest-5.4.3/lib/python3.8/site-packages/_pytest/unittest.py:258: Zenodo dataset can not be loaded.
  SKIPPED [1] /nix/store/lzggwjry1sc5zh1mwmbnarp978da4isk-python3.8-pytest-5.4.3/lib/python3.8/site-packages/_pytest/doctest.py:403: all tests skipped by +SKIP option
  = 4 failed, 318 passed, 5 skipped, 1151 deselected, 4 warnings in 66.03s (0:01:06) =
builder for '/nix/store/66jhylv56mdv0jxjlh5yv28lvb6dp69z-tensorflow-2.3.0.drv' failed with exit code 33; last 10 log lines:
    at com.google.devtools.build.skyframe.AbstractParallelEvaluator$Evaluate.run(AbstractParallelEvaluator.java:683)
       at com.google.devtools.build.lib.concurrent.AbstractQueueVisitor$WrappedRunnable.run(AbstractQueueVisitor.java:398)
    at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1128)
   at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:628)
   at java.base/java.lang.Thread.run(Thread.java:834)
  unable to create native thread: possibly out of memory or process/resource limits reached

  ERROR: bazel ran out of memory and crashed.
  FAILED: Build did NOT complete successfully (0 packages loaded)

builder for '/nix/store/nsv9zmm07ynvbhz19vzm2k4p85zm4m85-tensorflow-2.3.0.drv' failed with exit code 33; last 10 log lines:
    at com.google.devtools.build.skyframe.InvalidatingNodeVisitor$2.run(InvalidatingNodeVisitor.java:126)
          at com.google.devtools.build.lib.concurrent.AbstractQueueVisitor$WrappedRunnable.run(AbstractQueueVisitor.java:398)
    at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1128)
   at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:628)
   at java.base/java.lang.Thread.run(Thread.java:834)
  unable to create native thread: possibly out of memory or process/resource limits reached

  ERROR: bazel ran out of memory and crashed.
  FAILED: Build did NOT complete successfully (0 packages loaded)

cannot build derivation '/nix/store/r984pi40q4smyg5j3vv9xz1gbwkhblhj-python3.7-tensorflow-2.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jlf24yzhzwd78ms32gs65bjri3yyfsqp-python3.8-tensorflow-2.3.0.drv': 1 dependencies couldn't be built
builder for '/nix/store/ql3hr7na8wk6vsnfiyal3145skwm0m6k-tigervnc-1.10.1.drv' failed with exit code 2; last 10 log lines:
  Hunk #4 succeeded at 1990 (offset -46 lines).
  Hunk #5 succeeded at 2528 (offset -43 lines).
  patching file hw/Makefile.am
  patching file mi/miinitext.c
  autoreconf: Entering directory `.'
  autoreconf: configure.ac: not using Gettext
  autoreconf: running: aclocal --force -I m4
  sh: can't fork: Resource temporarily unavailable
  aclocal: error: echo failed with exit status: 2
  autoreconf: aclocal failed with exit status: 2
cannot build derivation '/nix/store/xkz72b1vclgrdv2cp9i6gqchv9d7wqfv-crowbar-unstable-2020-04-23.drv': 1 dependencies couldn't be built
builder for '/nix/store/zgqb5bnnjxnxx52307w1aac9c2n86s63-arion-0.1.1.1.drv' failed with exit code 1; last 10 log lines:
  No uhc found
  building
  Preprocessing library for arion-compose-0.1.1.1..
  Building library for arion-compose-0.1.1.1..
  [1 of 6] Compiling Arion.Aeson      ( src/haskell/lib/Arion/Aeson.hs, dist/build/Arion/Aeson.o )

  <no location info>: error:
      /nix/store/8madhhcxhxlf0rrc5hdsk65l206r3cc6-gcc-wrapper-9.3.0/bin/cc: builderMainLoop: fork: resource exhausted (Resource temporarily unavailable)
  [2 of 6] Compiling Arion.DockerCompose ( src/haskell/lib/Arion/DockerCompose.hs, dist/build/Arion/DockerCompose.o )
  [5 of 6] Compiling Paths_arion_compose ( dist/build/autogen/Paths_arion_compose.hs, dist/build/Paths_arion_compose.o )
builder for '/nix/store/37sxzhnsjav53g6p0yaa490jdhl6n9pg-tensorflow-1.15.4.drv' failed with exit code 1; last 10 log lines:
      [Analy] @com_google_protobuf//:protoc_lib; 8s
      [Analy] @com_google_protobuf//:protoc; 8s
      [Analy] @com_google_protobuf//:protoc_lib; 8s
      [Analy] @com_google_protobuf//:protoc_lib; 8s
      [Analy] @com_google_protobuf//:protoc_lib; 8s
      [Analy] @com_google_protobuf//:protoc_lib; 8s
      [Analy] @grpc//:gpr_base; 8s ...
  FAILED: Build did NOT complete successfully
  FAILED: Build did NOT complete successfully

cannot build derivation '/nix/store/239k67x3qb50kf865qqyyprm6iv19rq4-python3.7-tensorflow-1.15.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p3xyzvdfsjf1mbdqyxf5lzpc7sprc9b9-python3.7-optuna-0.19.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mgx1w2hyk2vz28z1b04lzrz3lp11d4mr-tensorflow_probability-0.8.0-py2.py3-none-any.whl.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9pa5mv3rd3wx203sxb2xhig5g2s0xa1v-python3.7-tensorflow_probability-0.8.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/7p8w918vmar2rpypkyx7gl5bcxh4vsng-python3.7-arviz-0.10.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4ffbxvx4q9r8ggv2pd6a43rx5cahgn2s-python3.7-pymc3-3.9.3.drv': 1 dependencies couldn't be built
builder for '/nix/store/yn4j52daks28wz0w3ffq4mwjiphwaw8a-python3.7-stumpy-1.4.drv' failed with exit code 1; last 10 log lines:
  Exception in thread AsyncProcess Dask Worker process (from Nanny) watch process join:
  Traceback (most recent call last):
    File "/nix/store/xkvjcsv75k1z7yjdwglz423wfl8biv0p-python3-3.7.9/lib/python3.7/threading.py", line 926, in _bootstrap_inner
      self.run()
    File "/nix/store/xkvjcsv75k1z7yjdwglz423wfl8biv0p-python3-3.7.9/lib/python3.7/threading.py", line 870, in run
      self._target(*self._args, **self._kwargs)
    File "/nix/store/hkq4q8xm70a2y3r9cx5jhdy01bpm5zyj-python3.7-distributed-2.30.0/lib/python3.7/site-packages/distributed/process.py", line 234, in _watch_process
      assert exitcode is not None
  AssertionError
builder for '/nix/store/5wlq4f22m3padkbywx4xcrs6z5ss7swf-python3.8-streamz-0.5.5.drv' failed with exit code 1; last 10 log lines:

  -- Docs: https://docs.pytest.org/en/latest/warnings.html
  ===Flaky Test Report===

  test_process passed 1 out of the required 1 times. Success!

  ===End Flaky Test Report===
  =========================== short test summary info ============================
  FAILED streamz/tests/test_core.py::test_sliding_window_ref_counts - RuntimeEr...
  = 1 failed, 971 passed, 441 skipped, 2 deselected, 7 xfailed, 96 xpassed, 17 warnings in 129.46s (0:02:09) =
[36 built (25 failed), 6 copied (108.6 MiB), 6.5 MiB DL]
```
